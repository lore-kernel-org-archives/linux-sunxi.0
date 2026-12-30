Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615636;
	b=mLbXt2XrymolwswOmdtSMge0aXgs4j0/FNhH6rDHL0jp79L5DHDMalUSPpSzv7NZHm+2
	 514ZUXdWcjPVTHmDKAN77VecxatPKVLkfkRzt4Kop1xooHzItcqPZw118SqMAPN/iqNLC
	 Fjh6x5sPy1FnwMvmjGlrLqXaHQ8K1DQls310L+fonBRvDmwsPEgVMsmd5uCGMVTZuKnCf
	 s4hOJc1OpcE+r58m39Cmw4uTbpBWsK2K7VyqCJAtbS2jjDGuDsPdxrMtwg6PQDaJNrhG8
	 I+S0WJUgsiiy0DGQx51vNT2/07XtBUgaSniMDGg7BGjHjKwMAtP0HKBQiKKXrZtt3iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
	b=LtRLlfVWx383W+SUOviY700nF/l6zw0fS64J1W9xrxlF96OcUdNmHDqMhjlMnWx0L0bz
	 7TuYQhWFH3WsF7OMzX1BFTDUIJarV+ozP34DK9JeMGz+L+Z3GtOyccyf3zIJxqF/g33+X
	 paoZwgOc7X1019Eg4Ic9P05YGcdfmFjSRaxpMb+xne0NQ93gH4rDGhTyDUWQ3xy8R3J3y
	 PE5iX82YBvjjkBRRBeMimXwBHy25e62+Br0H03peAVBQg5Jlud26NotMiQJvUpFDaF3F0
	 NtwEhkVR6jWLKl+A0QS5BVjxR15iCBRba2X2wGPkUjLcZWmcV0u/WURONbwzrgzHc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpM7+0FC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C69606A682
	for <linux-sunxi@lists.linux.dev>; Wed, 30 Dec 2026 07:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C69606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpM7+0FC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so45237045e9.3
        for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 23:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615634; x=1799220434; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=BpM7+0FCjUZKZpDLmlrXjuRuDZGQSrsbm6QQ3idF6NLW2Nlxqx3atLNERu5UX1Ur+N
         vtEuv3tnTyNkmKH9rEwJDEtL1PaCHZ6hmBOVFRNo03tHzOMRxxjszUyMBgkxeD1A6RxO
         F0TA3jGQJye+8WjLzJgbwWh+TKh8G4vLVoLtWL7KFWXMrAO2H1wFrgBgKAxVaBoZBThN
         Nfzy7QUbq3RrEGiODYs+DYYXsDH+YJ3iV/Pv3MBtkYjdyNgdqMzQWP6yc4o8fBTDTR5q
         EgMsQbJbmkX1K1iH/fIoD1kAFbHapdq+gJ1u2I6VMrYHKbzvKJKAbCoS4YVF7MvSsuBH
         8GnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615634; x=1799220434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=sdlzrswQ4u8ZteogQ+5ygpHp7g93LO0qsQLM5VSSDv4/F/k0UpCL4DL0r/O29myDEX
         NrqcIukdSIkUCaWYvyLDnXWvurF4E957TUIAIKK1BCI0P3iOUQNgQ2+BSKl43ZSsJUeN
         DcHltX+syDyjY5TOMq79SwTUZP6wiwaWWqqI/lSbroQabdM9nrW4/shicaAg8rKr+En5
         W5wVdTwDaG9/2j862jjExZxKEyTt6rkb6Z/HV/oHKBShjktSWEauheRv/VnDo4M4Ih2x
         /i27zzOH6n1uFm+Ws1E0pGsIbPBFtn155vLZPs7l0JhCx8X85TwU/jS9uD/830TebcPJ
         hEGA==
X-Forwarded-Encrypted: i=1; AL+hErH06oLZs6X3wjOgI7MUworLrliLFxrX2oBiknoGi9Ypt6UFGGD7STFK4PlEhhGXHw5R/dbw+E//dDnNLw==@lists.linux.dev
X-Gm-Message-State: AB4q+uESB8m4LJWLlPnpvb29CsffnLezIoxauRHk+V76HVVk1UGd/klc
	xau7Eue8WCXVvKue5EhnpaeOwqbq85SPvzohfTwUTib5eBg22eD7Vgi5
X-Gm-Gg: AZFdTZdPlD6NfFnSiK3pyNXUucpltbLAVHIo3DBjxc4l9kILCCd47iWg2OpAer9RlwX
	T3UHfEYdvhpXycpLkQi+EsGFfle0qNPsIfGoYzFuuRXK9iUFUDg5F+uNG/Rbc+u48Sp/2mduvN4
	nxZWjnSQ3JABaEDvwvXw+A4N7B/pVPMf64uuvLN1Jv2qLqtJRdQcpdG2qhen4PuxFfg2fNQSEzA
	6BLDiFFXkvsBiuR4rdw9IBhu2WNegbvuuVPOHNhkcfWa9WRwkciLqTz0ZRHyXK06CQZyvjmjWui
	Le/NeqwdtFXmcQAp4Aki3BFyEeXrBU5TFtUiD6D760rn3W9iH2/OPq/0et+6tPOz3g28Ds45U9n
	m87FMfH1FMW4E9qMN2Tho8i17Zcqxi4VT/XyxmECFKwQ1C4+tWkiWzsnzGI3XlNoQJOgPx04tW9
	Ik8Oc9+oT6syhMNSoKWXZxTZDHznsadh7KF+5Dxojnno3lSc43QbrRegk6w3CFL2kaxBQ3EUFIJ
	31UVfhBwOVfn5WKddwjQBoB4F2Wj55rIV/sfQuseOKJbx47fWxhm/JxMRfP59VqcLebpbvsvDeB
	/CgLEocYn0cmDTiVTQOFn8psEsA4XRfr1BU9jK3zOFe5aSdsbhGQn6TR9KXUb6afKUsHbp9pY/c
	csNgdAxbQSDhFxVGR1ofPM7OQYKWTuLhhNWqJ8M1RvNSRWo0tk1n7vSe+XhsxdQDtK0KyahiWFn
	cysnk=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr375080565e9.31.1798615633721;
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm364913875e9.1.2026.12.29.23.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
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
Subject: [PATCH v2] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 08:26:38 +0100
Message-ID: <20261230072638.197381-1-igor.klochko@gmail.com>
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

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>

---

Notes:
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

