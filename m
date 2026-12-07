Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613727;
	b=QAWfj3ShmCozeWs6oBV+U1R6mPa72QuJ3bjDK4nbX9a31NKTMh9wEtJ3KXNoib62ERIH
	 R6pidA5ka2j0tT70uwkCWufOLPl85kxDIsvV1BOk5UFkCcgR+RkjM/XDzOHBEYUGIgVXJ
	 30CwxK6C4xQmIq+P4sPHtojpRtTrm4IeX+l8hg3IJrEWKqzFeX6KOvXS+06Q1X4b3dQ4a
	 6CoGazatiRLK/2JpnwogjzEWw0yG+cYNwPNGNWbIN90/W25NKMNH8dZsKhHPTH7QT7ciM
	 ceiUxl9EDOFnF2s6Gc0MusdOGMputNxdWMbjG0LRYg0vI9Wb62yurR0h30BRrLOsXrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
	b=5eWsBRRavH4Qfa12OVIN1iCkaZQPcEl8rZ+4b1Xw9rsUAvvUvOb/DUlxr1y9QTdWhqbh
	 H7wm+rdeeePPZQAopnwgQCzeQY20ufiJd7af1mHokinAY5TtqmTuP9SPhzrWpo+h1k+Ku
	 8yz1RpTDoZ+b8k9MbWhbZJU15SrqYHdzw1zzoxfXFs50gPMEIOAN0ZP2gp+TkYyYyqFB/
	 +OUJPm5ip0GT1AKEM5FLOPlZ+XjxKwpGq0PLDGytBVuopflcnAFWZGt3Tywpmt4JYKXFL
	 TEtXACDtqm0D5MMrJovY0B8xNTuULeMv4QZr6EiEJR7m+0B9b9l1rnNrBQ7xn6n0y7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8cH+oXM;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8843606A322
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 03:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8843606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8cH+oXM
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so1179178eec.0
        for <linux-sunxi@lists.linux.dev>; Sun, 06 Dec 2026 19:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613726; x=1797218526; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
        b=M8cH+oXMkOlnaThEP3inbajCfe4YpZiq1VsLnfJaZpM4XqjYX8c+5psQYEpAkAwM7M
         ryu/qG05o8E15snNBgiGPoeg4/YakLSCn7HwG/ZeKb+U2Ud9fC/ZbHU8hT6b0BG8EFeO
         5tMrm+neoDM85s3KHBjUz/vEP4ZndwIV2XQKLF0qxM2Qo+22Sej2fwKOLUrhEFaetWrl
         GIRrauOIxkHTAC9BItAg2mjsvoUaifI9Wknjj6lOwpjHaezG/OndHzf2O1NFwcwf6fXA
         cauut6coF6/HOH3yU5XbHNm3pULzj+Fmp4Cgogbo2TH5rSvFPdj2gerj17TaNwV1Isst
         lVng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613726; x=1797218526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
        b=JjdMgehYiDOXxMfDbEjLkNBhwOssy0gU3XRa9opYtY0MjgEznohZIPOa62s779a+Bu
         P9nDrLRrg6ORool+6OEfvil+G2rE2ItQPihbeua392DETctX//SWrS8LfViSzOckRNN+
         NkbaHXaKayfaCHGInWJ1kigOtqRMThxFrVy4HXFy1ft6zu891q3EJYvUcCmJBbmbMKBS
         DnL7oZPyBmWI5DO9jwr4ioSc/boQ/ZgGF5e//ge87gqPY5LIjWjV/3CtxR8mb9s/fOLv
         dZj5T5vUeJIJC0VSTlYDOwu81mocGzhgzztAs4efXAeHOdMpipJFv4uKKBvJZaA6iJ8o
         6iKA==
X-Forwarded-Encrypted: i=1; AL+hErGWMuKL5T7AzT+oEWw1dyOSp+6VgsSaOH5Z3oyvcUqa+FhOiFmcnnrH8rF4F2PIHRBTqmnPEHXTup0ZWA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqasYdjsdudGDw8y7DR5+gKBm5sTXF5/xZu8UGfd0K2S92BfRR
	cy4VDdzP1EVDGcdaipRsESzcVmv1VSVIE4ia7ojNcLqjsklFH86WXA9z
X-Gm-Gg: AZFdTZcOHGC9ZlXWWSAJ9jdS653tBj3EEd0ZyvLxj9lfqYZ0RA9ETexdS84HJke+t26
	C66lhgoKTF20R/4YGhz3dDlNhck/zY8OZe3j1CfsXGC/yM7psc5bX1hTcEzQz/WxyuOCHr/sLU0
	qRhc11cvN/ZmbXkhF5th5b0XmqXc6/RKAPWEWQE2fxQz0sWpq+LURox6I9VK7dwKItTbIQxQp7h
	ryxVifG7E7ISOPm5Oldt5TK+WsNqYBu1DLpvftCRQoJxFr07XZo0Hl8gMqgeWkHiXDhWxnNE3Eb
	DjPyFwN/6gay7/SyP49F2W4E4G7xcceQcAw5DYfb2DuCbp7AHlM6wad+fBeVpwBvwQwsQVM+kN/
	XFTEVnIYM0EdTPc6HTY7Uijlj0w2UoM1f/qFKLo2GKBPN/j0fIcecwdFv/fYD9Kh+uKlaHwJjZh
	gGtZ2pkp6AeDSVByo+TbGdJc4fLm51bZWraOFEkV/cIm+IgZfy4OZyJ7v1UdwIumZsewH9N7aN4
	nz/ov6pD9hAohrAdfoA/SBszTzxu9sOh0JWLverGjX2bjTyX5Y3GddVcJn4b1U6N9XgKHePkau1
	XlgEPGEwWNB/cOBfhJarxAOqUkirmhQdPaNkgy/Znf98yCkuwlSFTPpTLHfjWUhUAF1oX0If2sS
	rdSCpVOtdvu/9pKc1uGdtacugndh+TYkeTo4410m48wwyp8ebfcHJ+6+duEt/v/VPbM2r6MlA5v
	/KieOlbUbUIRrcOIB4DrI=
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9782520eec.3.1796613725838;
        Sun, 06 Dec 2026 19:22:05 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36690959eec.27.2026.12.06.19.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:22:05 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Robert Richter <rric@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	George Cherian <gcherian@marvell.com>,
	Peter Rosin <peda@lysator.liu.se>
Subject: [PATCH] i2c: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:21:54 -0800
Message-ID: <20261207032157.15535-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Many files in drivers/i2c contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few formatting issues
noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/i2c/busses/i2c-mv64xxx.c         | 7 +++----
 drivers/i2c/busses/i2c-octeon-core.c     | 5 +----
 drivers/i2c/busses/i2c-octeon-platdrv.c  | 5 +----
 drivers/i2c/busses/i2c-pnx.c             | 6 ++----
 drivers/i2c/busses/i2c-sun6i-p2wi.c      | 7 ++-----
 drivers/i2c/busses/i2c-thunderx-pcidrv.c | 5 +----
 drivers/i2c/busses/i2c-xlp9xx.c          | 5 +----
 drivers/i2c/i2c-mux.c                    | 5 +----
 drivers/i2c/muxes/i2c-mux-pca9541.c      | 5 +----
 9 files changed, 13 insertions(+), 37 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mv64xxx.c b/drivers/i2c/busses/i2c-mv64xxx.c
index 06780dc1f1a4..1e1c575db0fe 100644
--- a/drivers/i2c/busses/i2c-mv64xxx.c
+++ b/drivers/i2c/busses/i2c-mv64xxx.c
@@ -1,14 +1,13 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the i2c controller on the Marvell line of host bridges
  * (e.g, gt642[46]0, mv643[46]0, mv644[46]0, and Orion SoC family).
  *
  * Author: Mark A. Greer <mgreer@mvista.com>
  *
- * 2005 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2005 (c) MontaVista, Software, Inc.
  */
+
 #include <linux/kernel.h>
 #include <linux/slab.h>
 #include <linux/module.h>
diff --git a/drivers/i2c/busses/i2c-octeon-core.c b/drivers/i2c/busses/i2c-octeon-core.c
index 93a49e4637ec..d18af59d6706 100644
--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * (C) Copyright 2009-2010
  * Nokia Siemens Networks, michael.lawnick.ext@nsn.com
@@ -6,10 +7,6 @@
  *
  * This file contains the shared part of the driver for the i2c adapter in
  * Cavium Networks' OCTEON processors and ThunderX SOCs.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/delay.h>
diff --git a/drivers/i2c/busses/i2c-octeon-platdrv.c b/drivers/i2c/busses/i2c-octeon-platdrv.c
index 6c9e108cefc3..dae40462fe5c 100644
--- a/drivers/i2c/busses/i2c-octeon-platdrv.c
+++ b/drivers/i2c/busses/i2c-octeon-platdrv.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * (C) Copyright 2009-2010
  * Nokia Siemens Networks, michael.lawnick.ext@nsn.com
@@ -5,10 +6,6 @@
  * Portions Copyright (C) 2010 - 2016 Cavium, Inc.
  *
  * This is a driver for the i2c adapter in Cavium Networks' OCTEON processors.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/atomic.h>
diff --git a/drivers/i2c/busses/i2c-pnx.c b/drivers/i2c/busses/i2c-pnx.c
index 9df76f4b15b7..06473b09d3a8 100644
--- a/drivers/i2c/busses/i2c-pnx.c
+++ b/drivers/i2c/busses/i2c-pnx.c
@@ -1,13 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Provides I2C support for Philips PNX010x/PNX4008 boards.
  *
  * Authors: Dennis Kovalev <dkovalev@ru.mvista.com>
  *	    Vitaly Wool <vwool@ru.mvista.com>
  *
- * 2004-2006 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2004-2006 (c) MontaVista Software, Inc.
  */
 
 #include <linux/module.h>
diff --git a/drivers/i2c/busses/i2c-sun6i-p2wi.c b/drivers/i2c/busses/i2c-sun6i-p2wi.c
index cf150dc77267..41cf1f1fba95 100644
--- a/drivers/i2c/busses/i2c-sun6i-p2wi.c
+++ b/drivers/i2c/busses/i2c-sun6i-p2wi.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * P2WI (Push-Pull Two Wire Interface) bus driver.
  *
  * Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * The P2WI controller looks like an SMBus controller which only supports byte
  * data transfers. But, it differs from standard SMBus protocol on several
  * aspects:
@@ -19,8 +16,8 @@
  * This means this bus cannot be used to interface with standard SMBus
  * devices (the only known device to support this interface is the AXP221
  * PMIC).
- *
  */
+
 #include <linux/clk.h>
 #include <linux/i2c.h>
 #include <linux/io.h>
diff --git a/drivers/i2c/busses/i2c-thunderx-pcidrv.c b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
index d58c97caf6b6..a48da58cdbec 100644
--- a/drivers/i2c/busses/i2c-thunderx-pcidrv.c
+++ b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Cavium ThunderX i2c driver.
  *
  * Copyright (C) 2015,2016 Cavium Inc.
  * Authors: Fred Martin <fmartin@caviumnetworks.com>
  *	    Jan Glauber <jglauber@cavium.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/busses/i2c-xlp9xx.c b/drivers/i2c/busses/i2c-xlp9xx.c
index ce253a41752d..a586ca09aa3a 100644
--- a/drivers/i2c/busses/i2c-xlp9xx.c
+++ b/drivers/i2c/busses/i2c-xlp9xx.c
@@ -1,9 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (c) 2003-2015 Broadcom Corporation
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/i2c-mux.c b/drivers/i2c/i2c-mux.c
index 53428098ddc7..68d996e28174 100644
--- a/drivers/i2c/i2c-mux.c
+++ b/drivers/i2c/i2c-mux.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Multiplexed I2C bus driver.
  *
@@ -13,10 +14,6 @@
  *	i2c-virt.c from Kumar Gala <galak@kernel.crashing.org>
  *	i2c-virtual.c from Ken Harrenstien, Copyright (c) 2004 Google, Inc.
  *	i2c-virtual.c from Brian Kuschak <bkuschak@yahoo.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/muxes/i2c-mux-pca9541.c b/drivers/i2c/muxes/i2c-mux-pca9541.c
index 9a59129bc50f..e4246dc80853 100644
--- a/drivers/i2c/muxes/i2c-mux-pca9541.c
+++ b/drivers/i2c/muxes/i2c-mux-pca9541.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * I2C multiplexer driver for PCA9541 bus master selector
  *
@@ -10,10 +11,6 @@
  *
  *  Copyright (c) 2008-2009 Rodolfo Giometti <giometti@linux.it>
  *  Copyright (c) 2008-2009 Eurotech S.p.A. <info@eurotech.it>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/bitops.h>
-- 
2.43.0

