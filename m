Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579277;
	b=P6HLxzLkN/apjmZu4eddrkEKoyXBm8AsHy0qRrvUoiQUHYbTzScRH2CN7dMvLFsbQ5Aq
	 aOeay+muZeUAg0mj2vnlAFVpLCAnDdUCLVPVTcQ+L0gj/pYkzTpR9eMBLKnCJ/kT2I8+X
	 fY1SHL02qNlaXv5It/SDUPHMKzn28+7EI4fOh1uNx8Up7uy++FKa9+w1GR+4LO9xp1aFL
	 /DCnWeG+Pb+X7o4+t9hOExQKYN96OgCHqXSkdV4bP8J9KHkXVfO8UBR3YoZ53KCTjKIzj
	 +fvTAqwZ2PJ3V0yZ9oFSZ0IpsLWFvnhe6hk9l7pGtz+Qj/bDgkGM6bBYwM5b55y1K0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2a1YYEH6TIjS1s8AfhOg8HYx4FUPEpPpbTTmuTXt9/I=;
	b=1zn7aq7LvxTrk8JmX5RPXonWmc7mNKC+fU8SBlJHKWCSXr7eY1TqSXvbEKwYms6s36qQ
	 Ji70PuSe1o62QspdLnTVSmH9lTarNS8zHp+ZWTIaAyOJyhYhKp46WHLnq7pgTUMeaQr1/
	 Fjrg3+TcFSbw86Rr+oRhLOUfCPgzyglZB0n4tKHyBUWpIZiHQ1cJJxorB8OBHG4CjTyu8
	 0AlI3fFyTcOVhYegg+wsymNjxl/I197Whdh1TXInf4t49SknGUHNviMv5EfkEwPNnP5v/
	 aYWkIo4/1mrTyetRwtWu/C8++HgnI7S/tgdgFaeH5ZgaJzVPFfDtGvIK6RNFcMs+z5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtNHnQuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD9F606A31F
	for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 21:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtNHnQuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBEEE1F000DA;
	Tue, 29 Dec 2026 21:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579276;
	bh=2a1YYEH6TIjS1s8AfhOg8HYx4FUPEpPpbTTmuTXt9/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dtNHnQuzFNitfccJ+U1EnY69jDgBxH+UOS3VD7M7JMIAKza+bLqiUe6jdfZKnjFvW
	 qFdrps+n/Ohwqa6COU/mf+qmux+uhANi0crri75SMvqKpz3SwhUq4d8lWRGVqAzY5v
	 suvccA+8QE4dEgxzqHjrKYdwcbDnYQms27rLlrBWGiujNrgah96cajElw8NqgNPGx1
	 YKcC9q404evbbXaf7LwcLUMru1b2xLfgAL0K446VP66ShE2VeVTmAC0GQx1DOY3Pjd
	 hAElSgV7KPk9FVaTJzwwiQsbuiX4AjLJog91uvxMan5WOiHnG9vhpPqq2L6oqO31Oj
	 5Y/9J6Ugo3AUA==
Message-ID: <sashiko-outbox-292102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clocksource/drivers/timer-sun4i: Never program an
 interval of 1 tick
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Klochko" <igor.klochko@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261229210805.189766-1-igor.klochko@gmail.com>
References: <20261229210805.189766-1-igor.klochko@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:21:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clocksource/timer-sun4i: stop-at-1 workaround fails in
  periodic and init paths
--

commit 945ca7640317234c86cb0169f55791bea261bd44
Author: Igor Klochko <igor.klochko@gmail.com>

clocksource/drivers/timer-sun4i: Never program an interval of 1 tick

This commit increases the clockevent minimum delta in sun4i_timer_init()
from TIMER_SYNC_TICKS + 1 to TIMER_SYNC_TICKS + 2 so
sun4i_clkevt_next_event() never programs an interval of 1 tick.

> diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/time=
r-sun4i.c
> index c2d04ab7cf2d3..9624b9ab3733c 100644
> --- a/drivers/clocksource/timer-sun4i.c
> +++ b/drivers/clocksource/timer-sun4i.c
> @@ -207,8 +207,13 @@ static int __init sun4i_timer_init(struct device_nod=
e *node)
>  	/* clear timer0 interrupt */
>  	sun4i_timer_clear_interrupt(timer_of_base(&to));
> =20
> +	/*
> +	 * A timer that is stopped when its counter is at 1 does not count
> +	 * after the next start. The pending interrupt gets it going again, but
> +	 * not if that start had an interval of 1. So never program less than 2.
> +	 */
>  	clockevents_config_and_register(&to.clkevt, timer_of_rate(&to),
> -					TIMER_SYNC_TICKS + 1, 0xffffffff);
> +					TIMER_SYNC_TICKS + 2, 0xffffffff);

[Severity: Medium]
Does relying on the pending interrupt to restart timer 0 work in periodic
mode?

sun4i_clkevt_set_periodic() stops timer 0, writes the interval, and
issues a single sun4i_clkevt_time_start().  If the stop catches the
counter at 1, that start has no effect.

When the pending interrupt fires, sun4i_timer_interrupt() clears it and
calls tick_handle_periodic(), which returns without reprogramming a
periodic clockevent device.  That leaves the system tick permanently
stalled with no pending interrupt left.

The same stall can happen in sun4i_timer_init() above, where
sun4i_timer_clear_interrupt() clears any pending interrupt before
clockevents_config_and_register() starts the timer, or on
sun4i_clkevt_shutdown() to sun4i_clkevt_set_periodic() transitions.

Handling counter =3D=3D 1 directly in sun4i_clkevt_time_stop() with a
recovery start (using an interval of at least 2) and stop would avoid
leaving timer 0 stuck across all modes and transitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229210805.1897=
66-1-igor.klochko@gmail.com?part=3D1
