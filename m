Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616177;
	b=t2ZIZlKwI3WcokyP2cxxI7wO/PJYzWfXz3s/C7C+opEkEXoekgc11T7W/RQ69XyDRbKv
	 S4RtHoXZFYKxFoSjAQAVDVzIdyMk9bb9vUefr0G5EEWidBiwpefAtgMaJtI+7sVr1dSHd
	 HoETI82Lr8QZyct5vxy6eVa+AucS7OiIl+NRvPuioNvYw0qJ7yrRR2MbMkCjP61klzHDl
	 JL4zPtMvHyDKc9xBO7y2o1qrN1QZCTY+C+HvqZ4xZ/BQoX22zS7wA1uGh1fP3NFFih0ct
	 Rk1CAKM+AeumQ59nGFGcEKouaf3MI0GeUhkUOlQDyhAzHpco5mOYf3ci4r7WgzI/jIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tO3NgN8tbN6ol9Bs1rVkx1ieFFlYe7XKNobkRQX8kcE=;
	b=citQuDw8UAwiNQEbZwkozibZTEKWExzA7eVKxsGlllWur+tsiF7Bswe7+klMDMNuLdG0
	 Gw/AD+kjkVkKuIzqFkh+DmkjVcKyAi/KGADhfnLO8CrSSNp4UzQQjbBQpd5sqeNDb0t26
	 7k4lob2Q0SBjrVv1wU/WjEV4lYd5q2jxfW/uQ4fQu3oVuGH/lWkCOvJppbSJYNkFJoLKE
	 eAt1uR2VBbD5orGmZH5Wz6BHOUqWeX1OElvX0Y/Kw2iPWenwUUIbQXo9jP2fujjHE4lyx
	 gacRZ803JJPnKgI8nLIdfPwLFyQ1RMX5APjjVwxpquvSP7b7eswxwynDK4AVX5qdi3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhjtiqgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A9B606A31F
	for <linux-sunxi@lists.linux.dev>; Wed, 30 Dec 2026 07:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhjtiqgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A281F000D9;
	Wed, 30 Dec 2026 07:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616176;
	bh=tO3NgN8tbN6ol9Bs1rVkx1ieFFlYe7XKNobkRQX8kcE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YhjtiqgDnbGLjDapNAjBsGZzz1WTNdXhZT+zZC2oIRCYFLbl+f46hHM6kFw7KODMa
	 Suu83elk+TIj+bEodhjV9dvYxerZqbnI31IyAKOcSSf+vyOpjulUKC2NlG5+8eO1GG
	 l/42cNKSPAQUkZye/QpneOBBLS8giD6nYvUvjT5GxbPWDetBREUGtyQi2YnT3ec+Zl
	 1hB6TXpNYzQ/Nb2CFBvNYUQAo4tKkdhNgUBaer3FHD79cuqUOtVau/5oKkHf5SFAKV
	 Uy18BIRJz+pT6prcJprqMlSmv9QWqij71X6hoqTx+m0tx58ucnTklomDalfl9SYEzW
	 QkhPY0H2LeDOQ==
Message-ID: <sashiko-outbox-292434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clocksource/drivers/timer-sun4i: Recover a timer
 stopped at a count of 1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Klochko" <igor.klochko@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261230072638.197381-1-igor.klochko@gmail.com>
References: <20261230072638.197381-1-igor.klochko@gmail.com>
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
Date: Wed, 30 Dec 2026 07:36:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clocksource/timer-sun4i: inaccurate Fixes tag and stable version
  constraint
--

commit a9b7efe9d77e9654ca1e3f87cce55eef3b2613c6
Author: Igor Klochko <igor.klochko@gmail.com>

> clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
>
> A sun5i board (PocketCHIP) stopped scheduling during a long write to NAND=
. It
> still answered pings, but every sleep and timeout lasted forever. The tick
> was overdue and no timer interrupt was pending:
>
>   TMR0_CTRL 0x85, TMR0_INTV_VALUE 238271, TMR0_CUR_VALUE 1
>
> Tests on the unused timer 2 of the same SoC, with the register accesses of
> this driver, show how it gets there:
>
>  - The timer is stopped when its counter is at 1. Its interrupt is already
>    pending at this point.
>  - The next start in oneshot mode has no effect, the timer does not count.
>  - The interrupt handler acknowledges the interrupt and programs the next
>    event. This start works, unless the interval of the start before it was
>    1. In that case the timer stays dead, with no interrupt left to recover
>    from it.
>
> An interval of 1 is what sun4i_clkevt_next_event() programs for the
> shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4=
i:
> Advertise a real minimum delta"). The core asks for that event since comm=
it
> d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
> uses min_delta_ticks directly.
>
> In periodic mode the start after a stop at 1 usually works, but in rare
> cases the timer stays at its interval. Nothing starts it again then, as t=
he
> handler does not program a periodic device.
>
> The start after the one without effect works. So if the counter is at 1
> after a stop, start and stop the timer once more.
>
> Results on timer 2, as "dead after stops at 1":
>
>                                 before          after
>   oneshot, shortest event       20825 of 20825  0 of 19091
>   switch to periodic mode          16 of 27668  0 of 25083
>
> Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real m=
inimum delta")
> Cc: stable@vger.kernel.org # 7.1+
> Signed-off-by: Igor Klochko <igor.klochko@gmail.com>

[Severity: Low]
Should the Fixes tag and stable version constraint be updated?

Commit d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real
minimum delta") only raised min_delta_ticks to TIMER_SYNC_TICKS + 1.  The
periodic-mode hang in sun4i_clkevt_time_stop() does not depend on it, and
oneshot mode could already program a 1-tick interval before it.

The stop sequence without count-1 recovery came from 63d88f1ac711
("clocksource: sun4i: Fix the next event code") and was factored into
sun4i_clkevt_time_stop() by 96651a0732d1 ("clocksource: sun4i: Factor out
some timer code").

The "# 7.1+" qualifier on Cc: stable@vger.kernel.org also matches neither
cited commit -- d6e152d905bd ("clockevents: Prevent timer interrupt
starvation") landed in v7.0 and the real-minimum-delta commit itself
carries Cc: stable -- and would block backports to affected older trees.

Consider changing the trailers to:

  Fixes: 96651a0732d1 ("clocksource: sun4i: Factor out some timer code")
  Cc: stable@vger.kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230072638.1973=
81-1-igor.klochko@gmail.com?part=3D1
