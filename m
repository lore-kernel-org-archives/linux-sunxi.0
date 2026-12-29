Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578498;
	b=etGlLVaE/SCoP33q6jB+8xs2+Qs0Y8WZ7+zbjo3l5OoTJi85Hnd7aLNdV/JS4fKhvBs6
	 8x33Rc0Yj0JssMpUHC6q1FKve0dLki44b/W9BYfmMinGRjp1GAOVTS+buNotqi3Rdi1gn
	 zEMKOgzBCVFB4m7szHA5+o+aPoQJhjL7xfPYTEY9xeWFZJvH7NmVb1yK0nmxDhJdjiwzt
	 k+d4LVqmAbqySNKZaerF1dflPueFCNsEAKKbcHE31R9tgtWblc4KeN1U7zRl9kfokoJk/
	 CMcmR9bFiI25XhBn9SSKJq6512k7HeEx57QwRP4cjafqWbEko3b81q4pvbpHMc/S1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
	b=obHYkO50UgGjzTM+4PfO/2Xq53gSMjyIW0x8DP7vatvrXgHfaeQhlp8uRf4QIO/F1Z6w
	 H5cOqxYUDs/p0f4gxCb/Ghpvs5c9eDPpsBDnwsmanqgNsgLpTFwvjlblM+6kSXnIjCFPI
	 czh4r9iBfu42uCqVDtC2BaBidG899x5RVZ4cZeNKnPofMSy2m5VwLmB+t9dyE+vCYZxSU
	 Lrt4gQ0ryri/ihr0wOndPHKdUKBg1nIdIaXUIx9DBhzlJ9igom+5mDtMYZMrKz1sySx6Q
	 Hk9GNGq/YOHRrno1ghf5C2OgcaklHwh1OX6a62/9FTJKPn8UewpMU7+p+Udu/rER/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sStXrARE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BFD606A682
	for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 21:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BFD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sStXrARE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so60159205e9.2
        for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 13:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578496; x=1799183296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=sStXrAREsQjMQFB21TmtON4vAPXJrpu4qjmHZU/UKlxfaNSVWLJoCKrzPZr/PkKwLi
         SIzoxfj0imUw9M4uXueNI6vrQ4BskUGD41NkhyDU9ElrmGnqhcSZ4O/F6UR4qbsmGaB+
         ULa/fWdExrASAMyQpf/gr40Te/Rdq1u2wrQmM+oBpq/3T8+qQKqEZs1/NDmDrKLTNG/W
         cXcwlHw8UMEebz2hqf9sCpzCrAk2r0eifxlX0y843DDLHGp6v6jhrmwC6X5K6wvPphSB
         hWIS5gABHTFCySx50zEm/y4bNsQG2CcKS3WOAnG8sxEfO3vuJuaCbNiSmmIdMSA/WPrj
         OrsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578496; x=1799183296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=PxZY62c8gnEcKZEqEUcTdB9/1STrRwpIHuup0iGLUbhkgvvjLwOSAOhqrQ7dKkvBYI
         1WoF1275hPrJnn4EKtxMrEh6fNCfm8k4qnoaOYTk0NvzwWIPhMUz0f1MliabIPNNxFLb
         J0tzRsI9xmeqJI7XWYQojhxj4xwQCsFkFP/hx5IfXN53NICVZQIZ/GDC+pWptbvwjjYA
         +EaPkuT7EmQZ39/wo5jCD2pzffd70VmN/aCyjsb8BSflV/Swg3is2FighLIognGYc0D3
         N4pcDVm3WxFuRjMmLXgC/sFTkMHHGgsN8zN2gGYd9D3AnMad+mCEg3C2Ima2yLA+eJp9
         BvzQ==
X-Forwarded-Encrypted: i=1; AL+hErG2mJM7FWhfnmHn+eizv4+wEzlVBsSmZKu+63DKKHwX6efsDVAgP6WqGnhR3wrj/+vlNeamlQ16eHdjKg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIJKNzbXmMPpHJOScoWErKIaSbTH52zVT4GMvetwvhdJIiuOEm
	9TKKU9j9zbF7MkzQvAQjJ+d7vpxC1t0e+HfJ7h9O3KAGOGChrvGUuTQn
X-Gm-Gg: AZFdTZejOKHYIlGL6o3LQZ/yyUV+tqMlUHPDCeieHTDKUhwZ9GgOYh8HIztRHAezhWz
	rXE0tUbqX60ZO5UrHHYs2ByIZ9ALANvJrN3Oo7BRa9Kas+m7eZed2ED7z/loYtWifuPRS2Io583
	R3uSTmv89mIXFHxb0fSR5oARXchungntFLLFCRWuvRrILbKEUHOJ6EJmLm+11I7bKQTbe/kyJFm
	p9c5eURYzhrl1eqoC051ZfxFiG4SiU+iOH6vs5Xz0eiaR6IyylrNbok/g2D8QPshkgrivcO6pJT
	2g8KcbzCq8m1yRnH+PKr0vRDO8WtHNom8xvxAWiEISzpJw+DG61Hch8vyfR5ubHMl1s2IkIV3Eo
	TjaVXtVrKVEvlDOABmvbeN9Kjec1ZddZoTGCzMEgv6r5LYIKD0du25dAVPuWOZhnRJ2RazvdXan
	mNrtPPY1Rk7ro84Pt1JeSgyfDF5sdNGnqho4+HkxD2EUoHxrT+7oVIF2U7I3cYzBoe0PsfB5QBo
	R9JB/Cr67j2aIqA85UJZEI2ei4kGX1bqFgTu7YSzgAvo5Sma4t3Zec1+fYIJTO53k68t04T/BHj
	vYNh+XhAIojLGMMozU93TI6J7H0MYJ4gA/esA8Pnclh7Qbv7gADx0e3/G2Utx1jvRpMqMMLb6lm
	XgEMvNONphdMpD9Rl6d032svCPRHdfPyj7apJGjkAOHaP/KSN3sr7ehUhgg==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr98633905e9.11.1798578496119;
        Tue, 29 Dec 2026 13:08:16 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm66180665f8f.23.2026.12.29.13.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:08:14 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: daniel.lezcano@kernel.org,
	tglx@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	megi@xff.cz,
	felixonmars@archlinux.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Igor Klochko <igor.klochko@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] clocksource/drivers/timer-sun4i: Never program an interval of 1 tick
Date: Tue, 29 Dec 2026 22:08:05 +0100
Message-ID: <20261229210805.189766-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A sun5i board (PocketCHIP) stopped scheduling during a long write to NAND. It
still answered pings, but every sleep and timeout lasted forever. The tick
was overdue and no timer interrupt was pending:

  TMR0_CTRL 0x85, TMR0_INTV_VALUE 238271, TMR0_CUR_VALUE 1

Tests on the unused timer 2 of the same SoC, with the register accesses of
this driver, show how it gets there:

 - The timer is stopped when its counter is at 1. Its interrupt is already
   pending at this point.
 - The next start has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly. Before that, min_delta_ns kept every event
at 1 us or more, which is far above the limit at 24 MHz.

Raise the minimum delta by one more tick, so that the shortest interval is
2. The start after a stop at 1 still has no effect then, but the pending
interrupt always recovers from it.

Results for the sequence above, about 780000 runs each:

  shortest interval 1: stopped at 1 in 31841 runs, dead in 31841
  shortest interval 2: stopped at 1 in 32379 runs, dead in 0

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
Validation and text for this patch was AI assisted.

    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the sequence
    above: 15393 of 15393 stops at 1 ended dead. The bit was never set when the
    timer was stopped in my tests. So this may be a second problem, or the same
    one.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t
    
    An alternative is one more start and stop in sun4i_clkevt_time_stop() when
    the counter is at 1. It also gives 0 dead timers and avoids the start without
    effect, but needs one more register read for every event.
    
    Kernels before 7.1, and the longterm branches up to 6.18.y as of today, do not
    have d6e152d905bd and should not need this.

 drivers/clocksource/timer-sun4i.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..9624b9ab3 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -207,8 +207,13 @@ static int __init sun4i_timer_init(struct device_node *node)
 	/* clear timer0 interrupt */
 	sun4i_timer_clear_interrupt(timer_of_base(&to));
 
+	/*
+	 * A timer that is stopped when its counter is at 1 does not count
+	 * after the next start. The pending interrupt gets it going again, but
+	 * not if that start had an interval of 1. So never program less than 2.
+	 */
 	clockevents_config_and_register(&to.clkevt, timer_of_rate(&to),
-					TIMER_SYNC_TICKS + 1, 0xffffffff);
+					TIMER_SYNC_TICKS + 2, 0xffffffff);
 
 	/* Enable timer0 interrupt */
 	val = readl(timer_of_base(&to) + TIMER_IRQ_EN_REG);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

