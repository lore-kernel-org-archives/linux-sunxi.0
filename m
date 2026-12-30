Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656433;
	b=1Gu2nTAi2nq20RCmBpwd5nM5dY4igOBtbvFoe+n8tGsbXoK4BoYNeST4xlvA1CoNeGM9
	 XD4Wq/7LyBtFsj+l6lhp/7bio/yYMbtxRFTlVB44JXVqUmxZNJn5YVB3o6NeX86Fv50e9
	 U5hJY4+8pTc55S9XpL/64ZnAX/OZFls4Q/7DSGmuCtwqjIHyOWKiIwfdFblz0Qbv7wlaR
	 nvWVZ4tqRvdKPd0/8F75APiONaeNaUdpNb0XLULlkDiBTDeg4LgpAmsUJpbx+IHXfl7da
	 G9WE6ZF7iP2dUu7y3Purmx2BQv5zsySW7OuFnDB1/4rthWlYtu04e52qXN9kCYGD1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
	b=dKDQF8EEg3M5qSeiGiTe34ED2mzjmALK+hdUTS72akP71TrPUg5h80nPx9eqAGjyjeqB
	 8qAlR0oewbXwxQOirAseY8+iSWDSo4R6YcsHdlAQEjblfruraAuvatkYfgBSr4lJ52eKO
	 lYJ07XXtzc4cvKa5N9hrY38MdT+qugjcb+MF0Uca2VAQ4IuEns0vKVRiCwl4ftdEtdJrv
	 VUXTfnGS4Llel1jBd0adLSaQ/2nVffcnrlpf+QQncCF1sC0M7V593XY5vYs2CwL1TAxaH
	 iIVnC6VYIRiKLH0Wgl8BL0jHZSm9RZmQ3yeX86NXiQhUkcF14Vrqaer4h3Fy7UONs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jL1q0ed/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A747606A684
	for <linux-sunxi@lists.linux.dev>; Wed, 30 Dec 2026 18:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A747606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1q0ed/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso48856115e9.3
        for <linux-sunxi@lists.linux.dev>; Wed, 30 Dec 2026 10:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656430; x=1799261230; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=jL1q0ed/kHAvPHBY/xtpEa0h8iKbiWpmy9KPzSiEIwpwTy4jFHYliUXYDVl46JOz5x
         VA0TIiSciGog/m1XEQPank2znA5z3P0RxC0YdZRFReUChWeIUYX2tfDpaZfGhb1Bgw9q
         nYvid1Js0iPN+8FsyUWQ6dDULItueJJk5WMPhgELV42Tw4axXGZ/h9OZQ7nsk7rKFLnK
         Lm/HTzT0Nqi9qFlyIX8L22QR/w7EnVOeSWipBWcUMyHgS3zwniVwYzQ2rFv+Y1AI3feM
         DiuD+YUYNRwH3perNosMWrgi1/CojW4EHC9je4AoK4/bkuac2DbfZrXfodkWI3yUL27K
         R8GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656430; x=1799261230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=ZVrAObHTBr4x0E6C3HV6+a5cPCyge1bPJh6DruWHtMN0RPi87huEGS4Kwnd8ksvgmj
         N45zbYqoArqlZWjszJAXyqqaUSn79GW/N476MBuNbOq5Ey0lBbpIqUH7S7+eWsfvG/dJ
         84i6P/WCz++Xt/SGXZfRqVjR8Ha8jufcfWUgl3BT0qbLfctxhP3rnyzVVoE7RlMXcGE7
         qI5MIV/u9uSp1KsTW0z3I+sUP0Bexk8LnnmrWOVyCPDN3MvlO0JoDV+cHJs/2/AYFU9P
         2/Y6d4DhoH1kyAEJ5ICwGeXNWCgqrUdBdabyHdJlohVg/vYYHf1ViMg8o5Dq7NuLGejU
         n/bw==
X-Forwarded-Encrypted: i=1; AL+hErGRrbHy/bqExpDLY2loJUhBvRU3qwEUtmG35Flk3ZqXjx7WSbZWhbppUMliaol7F/yV9szTDRKsv2Ka2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uF2svCqss+mCxE6PvSW6019w+sUjxvGkGBONHKnv4Jii26wejFT
	mbaF1xfhhEodFwNGMUNdfK8HWB7ymNrPmy0lzQvI6FJ9DIihk/mlesM+
X-Gm-Gg: AZFdTZfaLwYWZMlFL1hz2z6X3qwcHdQefy05KcrM+cRM3ILMIu4XAVDnEwTFcnCvxLq
	huZ5Uc3dVfrjFJB6QDKi+jzEzkrjZKuERSR9moU7EEbkGno5cgmbp3Gws7WDIi2jZFPaVBKY1qb
	CODamzwL4S5Uj3uInhsXzil6wtaxhJgsjQ7MYFkzeYhZQesBYIzIMA3ZWAXLmsjAykAyv1bYOye
	b1ud7wxATLuR5xV/2pBargzLmyWNbf+TYg/52AluGhQLoQRGNV0vB6D0yCxVBaDDXJHMr5AOpUR
	T+jJR5obmDFb8YLVF6wwviARvtmDQFLzH2TaFDoCFR3N64DRWfqQXlLZuxbnx+P4Ax8zWTqmBF9
	6Qc85ddFN5ke1gqEessnQk7ZK7tr5BTlKG07JSKEGnpvHcENrjIQi1tLmTtTa1taSA4xgx0X0fX
	NE9u7AK4qrWYtTbEvhC6tNtTNII09RqoDTd8Uj6atR7Ms4Po2YPnZpWf/JA3PS1V2FvGLouRVyr
	ZVlruzN8DBCH/mjTpQ8Opr7NPntCrgcW2IFUNIjOrqqd6C9Dpm2larirybL4lOLWOSKc4VK2Ael
	nKqtZrIxAAWpx9nL+RJHYQIaYE2e0svpKs7N/x1drKZ37zbXbP94QXxr8hWNOzGRPV6k0xigshJ
	G5dNGkPIOzwp49SaZlKVIv3S06Ub7piDrHk5VQw/AISZPSMtqziwYS0xhmg==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr396553085e9.31.1798656430269;
        Wed, 30 Dec 2026 10:47:10 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm890199385e9.9.2026.12.30.10.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:47:09 -0800 (PST)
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
Subject: [PATCH v3] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 19:47:04 +0100
Message-ID: <20261230184704.226384-1-igor.klochko@gmail.com>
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
 - The next start in oneshot mode has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly.

In periodic mode the start after a stop at 1 usually works, but in rare
cases the timer stays at its interval. Nothing starts it again then, as the
handler does not program a periodic device.

So the hang in oneshot mode needs both commits. The periodic case does not:
it is possible since the stop and start sequence was added.

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: 96651a0732d1 ("clocksource: sun4i: Factor out some timer code")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
    v3:
     - Change Fixes to the commit that added the stop and start sequence, and
       drop the version from Cc: stable, as the Sashiko review of v2 suggested.
       Explain in the changelog which case depends on which commit.
     - No code change.
    v2:
     - Recover in sun4i_clkevt_time_stop() instead of raising the minimum delta.
       The Sashiko review of v1 pointed out that no handler starts the timer
       again in periodic mode. Tests confirm it, but it is rare there.
     - Add results for periodic mode.
    v1: "clocksource/drivers/timer-sun4i: Never program an interval of 1 tick"
    
    This was found and written with an AI assistant: it read the
    timer registers of the hung board, wrote the register test, and wrote the
    patch and this changelog.
    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the oneshot
    sequence above: 10496 of 10496 stops at 1 ended dead.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t

 drivers/clocksource/timer-sun4i.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..5a477bcf2 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -58,6 +58,20 @@ static void sun4i_clkevt_time_stop(void __iomem *base, u8 timer)
 	u32 val = readl(base + TIMER_CTL_REG(timer));
 	writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
 	sun4i_clkevt_sync(base);
+
+	/*
+	 * If the counter is at 1 now, the next start in oneshot mode has no
+	 * effect, and in periodic mode it rarely fails too. The start after
+	 * that one works, so use up the bad one here.
+	 */
+	if (readl(base + TIMER_CNTVAL_REG(timer)) == 1) {
+		writel(~0, base + TIMER_INTVAL_REG(timer));
+		writel(val | TIMER_CTL_ENABLE | TIMER_CTL_RELOAD,
+		       base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+		writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+	}
 }
 
 static void sun4i_clkevt_time_setup(void __iomem *base, u8 timer,

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

