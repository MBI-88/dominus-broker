package middlewares

import (
	"crypto/sha256"
	"crypto/subtle"
	"dominus-broker/internal/infrastructure/enum"
	"dominus-broker/internal/infrastructure/event"
	"fmt"

	"strings"

	"github.com/valyala/fasthttp"
)

type checkToken struct {
	token []byte
	log   event.Event
}

func NewMiddlewareApiToken(t string, log event.Event) Middlewares {
	return &checkToken{
		token: []byte(t),
		log:   log,
	}
}

func (c *checkToken) CheckMiddleware(ctx *fasthttp.RequestCtx) error {
	if t, ok := c.log.CheckID(ctx).(*fasthttp.RequestCtx); ok {
		ctx = t
	}
	path := string(ctx.RequestURI())
	if strings.HasPrefix(path, "/swagger") {
		return nil
	}
	token := ctx.Request.Header.Peek(enum.X_API_KEY)
	hashedToken := sha256.Sum256(token)
	hashedKey := sha256.Sum256(c.token)
	if subtle.ConstantTimeCompare(hashedKey[:], hashedToken[:]) == 0 {
		c.log.WriteLog(ctx, enum.ERROR, "checkToken.CheckMiddleware", enum.MATCH_TOKEN)
		return fmt.Errorf(enum.MATCH_TOKEN)
	}
	return nil
}
