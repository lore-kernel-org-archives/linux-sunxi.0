Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594323;
	b=o6GCqCB9SdCzhGVKn1eB3uL6cbuCFHx7+ekduWTtJANbDl+U6OgvphVez4fySYXP3xGY
	 FCORKwVj0TQm/YeXPEtlKhxba7eRnvagKTwg09xk19+/dCcY1q1+lY8d/nB6/Pi5ktkBA
	 f456fBvurKf7jHq0rQtSS8HkC/Df8+z1WefrCors6EEUdHckFcUXyvG7o0sp3bMtDhxit
	 qoKNHjazGNGIQEVThVH2Oj8uQiodJpwLthjxujYhgYPNdKZgfwfyfdHdx+fL0sxcnXcAA
	 XcWfoVqte6vXxxXqjHD4l/ljBArNamjSVULQuRsj25nyUv5ifLcC97mFYYx1zCIQuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BzJFygjiU6puyyT2mw8NcO/5khX3CYR2qdWJ0sH/sy0=;
	b=bMAD7LqAqOxRwbKzSREshTyeWH5iGJZiSlXf8n1laVWZLcG4geYqxMoGkMATzfqw5hvB
	 w5QeInfhh/g2A8O9KgnMrEwM0rpxcwybTFmw0x4xv1i7XR7tcmAp3Q/KQ7R6MFcriMW32
	 CfsPaf4S+Xi1VO3ZkU4QpknQeK0qd6TOZiYwEPiAac2H1rtn0WnBifgo9Wl0uvZ1lrpDJ
	 y5LVHyxXp0olAIUKfA4f+4woYvtozRg1U2dcsftvO3m6ggXVobB/REfVoPYDB7rDEdX5R
	 +/qn+1mOjNylduIZlwtKABA9eXnRvjcewg/BQCg/LeAtzLdVE5NBT1O44PxRZCgYVHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyavah6l;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB991606A321
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 21:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB991606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyavah6l
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso1468347c88.1
        for <linux-sunxi@lists.linux.dev>; Sun, 06 Dec 2026 13:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594322; x=1797199122; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BzJFygjiU6puyyT2mw8NcO/5khX3CYR2qdWJ0sH/sy0=;
        b=cyavah6lyhRPB4fPa9D79UkMqfk6OJ6PobuYZ8C+dzsqlZNA0r3VAiriBMyrJ144Za
         wUAhxbcOMyYikB7ps1nk70RSVg8mD9gSPP7aRN5DBlcIw9nBCtTMTjOfQoIYGz7L4gBq
         lFWnTak7tdA004ZoNV3lzrJohLWd8ZIiNusMu0Jk7VNLKKmp7WjnKknHk0rYLTROfw2x
         hRhpthD8fmy4x7rHzKU+3qAwQK14bIXpUqRAzF/npD4RDxlma8nz8MaAhZqpwgGlWbuh
         rZtXk+K1YeVBTjDuwfT5OHSKiMrpEFC/+VZMEZ5LsFFS712lwcQiuRwDmr/+Eg9JMEkL
         RgyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594322; x=1797199122;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BzJFygjiU6puyyT2mw8NcO/5khX3CYR2qdWJ0sH/sy0=;
        b=g3jC22/JLLrf1DLLzFhYQ72cnKnGxsjgma5lE5vrW13c+8DcXlRYKvfuXOnySzDY5p
         kkAoCs2Q/5fpt6K6FBt3R48AEKawXAUYAIBTWWQRJW07WUksziSozeD1JDvu5R4dk4t6
         5oJ1SDwcG1KxZJ8NUEqNOEtpnwIvje/Y4dEkVFFcKain5lsKLSi72iRi8/t5baqyyFXO
         /ZibAxEovV5dFwIWEQofxlVmT//j2KsctrRmSx4vPNEPBuDY3QBjnJACV+neIo8lTL0F
         u8BcCMNmNDAyNnN2vG580P1+OFIZpII+ORnc+RBJa9bMF49C6c651L/oilnEXiVoXz4n
         EJLw==
X-Forwarded-Encrypted: i=1; AL+hErG7Syrxkq2tgG+KWOdswNbf4JBd+CUUXMIITXnFn0IVNTcHbtteH0z01l9yqP7F3ikH6vwLEyAUyp0tOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH0aCy344/juWC2/BlyLKTBLOhN2ZB9TV1a6Jf4VcJbf/kU2o34
	nupQ21MDQeAmad7D0w6Aw/fGYdYLNP1Qxv1V7I3R18o1kSFFqZn0Z29o
X-Gm-Gg: AZFdTZdKPKerNhw9YiX29tqFm24532zUK8YiGxMAkSfTPjcS4wzu2W1LNuY+QQPvVm6
	fd5HeLydGNCykCWLMIyzoHaBVJC2GtqBoXbo6QnkBSVSw495OlBvmPOOWeBmu74DgR2T3Eq4YHf
	Ju/xKqcT2/ND5UF4Nqr8/xzs0U/8ZNhbuaghDlcmvGmjQcSKxequZc7pVDavIpKuYiWe6VvoKJh
	Cp/SRNdSp4+zroHbRPuvJEql5hf7IpAaFFj4EkP38YgAK6xyG5qJE2xqzq817Bd2u8tuyhXvkN0
	TzivtpRGX7sE88FOnN0QmLD0yRvCvU8xeZR5TLuOq3/svSdEwtT34Iycy0qKc5ODimoOl5jWWyP
	xryeCNpc07CjPJgnmnLrHzizaGx/BOtuY255n5RegTL3IpAn7xLn1TBzHmpzNSY4VMeXSrhhxDV
	pvkuzl5t8Pja7515n6i60ACejin4879nTtLYTwwhxhxUaRddsBAbS5Y3YtK+guxX2NkzkMzvD/W
	tzJbj57vz5EWgP0ARrT+RXXdqTr8e94vYvajAtL1q9quxMn1Mf02jGOKnbIwIF5FUXuK4cBpec4
	U3phqEi0UVowS92HlE0/TbOLJLJwvfWVRwK/biCTuEa3fDx7UZV4MQq0HyLWMA1AkwAh7FaFKfY
	Pvla7EFnHnwhsj3BdvJaMYpby8cWpA98CKJP5AcaRFQxc+kr4hw9PmwLxFjANO10JmE+QncLb0N
	J5Q7qTUZBOND9gpDAam48=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr14648409eec.33.1796594321777;
        Sun, 06 Dec 2026 13:58:41 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm57886971eec.18.2026.12.06.13.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:58:41 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Radu Rendec <radu@rendec.net>,
	linux-arm-kernel@lists.infradead.org,
	linux-openrisc@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Baruch Siach <baruch@tkos.co.il>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Subject: [PATCH] irqchip: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:58:33 -0800
Message-ID: <20261206215838.253587-1-enelsonmoore@gmail.com>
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

Many irqchip-related files contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few formatting issues
noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/irqchip/irq-atmel-aic-common.c | 5 +----
 drivers/irqchip/irq-atmel-aic-common.h | 5 +----
 drivers/irqchip/irq-atmel-aic.c        | 5 +----
 drivers/irqchip/irq-atmel-aic5.c       | 5 +----
 drivers/irqchip/irq-digicolor.c        | 5 +----
 drivers/irqchip/irq-dw-apb-ictl.c      | 5 +----
 drivers/irqchip/irq-mvebu-gicp.c       | 5 +----
 drivers/irqchip/irq-mvebu-icu.c        | 5 +----
 drivers/irqchip/irq-mvebu-odmi.c       | 5 +----
 drivers/irqchip/irq-mvebu-pic.c        | 5 +----
 drivers/irqchip/irq-ompic.c            | 6 +-----
 drivers/irqchip/irq-orion.c            | 5 +----
 drivers/irqchip/irq-sun4i.c            | 5 +----
 drivers/irqchip/irq-sunxi-nmi.c        | 5 +----
 drivers/irqchip/irq-ts4800.c           | 5 +----
 drivers/irqchip/irqchip.c              | 5 +----
 drivers/irqchip/spear-shirq.c          | 6 ++----
 include/linux/irqchip.h                | 5 +----
 18 files changed, 19 insertions(+), 73 deletions(-)

diff --git a/drivers/irqchip/irq-atmel-aic-common.c b/drivers/irqchip/irq-atmel-aic-common.c
index 7a1d60ee0d51..f9d52436b2e4 100644
--- a/drivers/irqchip/irq-atmel-aic-common.c
+++ b/drivers/irqchip/irq-atmel-aic-common.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Atmel AT91 common AIC (Advanced Interrupt Controller) code shared by
  * irq-atmel-aic and irq-atmel-aic5 drivers
@@ -8,10 +9,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/errno.h>
diff --git a/drivers/irqchip/irq-atmel-aic-common.h b/drivers/irqchip/irq-atmel-aic-common.h
index 242e62c1851e..0bdd7b985865 100644
--- a/drivers/irqchip/irq-atmel-aic-common.h
+++ b/drivers/irqchip/irq-atmel-aic-common.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Atmel AT91 common AIC (Advanced Interrupt Controller) header file
  *
@@ -7,10 +8,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __IRQ_ATMEL_AIC_COMMON_H
diff --git a/drivers/irqchip/irq-atmel-aic.c b/drivers/irqchip/irq-atmel-aic.c
index 4a7935e75e4d..dcf5f307536b 100644
--- a/drivers/irqchip/irq-atmel-aic.c
+++ b/drivers/irqchip/irq-atmel-aic.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Atmel AT91 AIC (Advanced Interrupt Controller) driver
  *
@@ -7,10 +8,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/irqchip/irq-atmel-aic5.c b/drivers/irqchip/irq-atmel-aic5.c
index efc791da5832..f09086752276 100644
--- a/drivers/irqchip/irq-atmel-aic5.c
+++ b/drivers/irqchip/irq-atmel-aic5.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Atmel AT91 AIC5 (Advanced Interrupt Controller) driver
  *
@@ -7,10 +8,6 @@
  *  Copyright (C) 2014 Free Electrons
  *
  *  Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/irqchip/irq-digicolor.c b/drivers/irqchip/irq-digicolor.c
index eb5a8de82751..6920c2abc94f 100644
--- a/drivers/irqchip/irq-digicolor.c
+++ b/drivers/irqchip/irq-digicolor.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Conexant Digicolor SoCs IRQ chip driver
  *
  * Author: Baruch Siach <baruch@tkos.co.il>
  *
  * Copyright (C) 2014 Paradox Innovation Ltd.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-dw-apb-ictl.c b/drivers/irqchip/irq-dw-apb-ictl.c
index b3673bc1205c..b56eb2414d7f 100644
--- a/drivers/irqchip/irq-dw-apb-ictl.c
+++ b/drivers/irqchip/irq-dw-apb-ictl.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Synopsys DW APB ICTL irqchip driver.
  *
@@ -5,10 +6,6 @@
  *
  * based on GPL'ed 2.6 kernel sources
  *  (c) Marvell International Ltd.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-mvebu-gicp.c b/drivers/irqchip/irq-mvebu-gicp.c
index 10ff1f49425e..6b7868ffaa4d 100644
--- a/drivers/irqchip/irq-mvebu-gicp.c
+++ b/drivers/irqchip/irq-mvebu-gicp.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2017 Marvell
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-mvebu-icu.c b/drivers/irqchip/irq-mvebu-icu.c
index 74ccf72497e0..e5da7568baf9 100644
--- a/drivers/irqchip/irq-mvebu-icu.c
+++ b/drivers/irqchip/irq-mvebu-icu.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2017 Marvell
  *
  * Hanna Hawa <hannah@marvell.com>
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/interrupt.h>
diff --git a/drivers/irqchip/irq-mvebu-odmi.c b/drivers/irqchip/irq-mvebu-odmi.c
index 94e7eda46e81..9cf3e59a5a67 100644
--- a/drivers/irqchip/irq-mvebu-odmi.c
+++ b/drivers/irqchip/irq-mvebu-odmi.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2016 Marvell
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #define pr_fmt(fmt) "GIC-ODMI: " fmt
diff --git a/drivers/irqchip/irq-mvebu-pic.c b/drivers/irqchip/irq-mvebu-pic.c
index b33f08eed98f..b03813ad348f 100644
--- a/drivers/irqchip/irq-mvebu-pic.c
+++ b/drivers/irqchip/irq-mvebu-pic.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2016 Marvell
  *
  * Yehuda Yitschak <yehuday@marvell.com>
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/interrupt.h>
diff --git a/drivers/irqchip/irq-ompic.c b/drivers/irqchip/irq-ompic.c
index f0e0b435bb1d..8431ea072715 100644
--- a/drivers/irqchip/irq-ompic.c
+++ b/drivers/irqchip/irq-ompic.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Open Multi-Processor Interrupt Controller driver
  *
  * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>
  * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * The ompic device handles IPI communication between cores in multi-core
  * OpenRISC systems.
  *
@@ -55,7 +52,6 @@
  *   | ompic  |<===/    | Device |<===/
  *   |  IPI   |         +--------+
  *   +--------+*
- *
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-orion.c b/drivers/irqchip/irq-orion.c
index dddbc05917c0..47bda261f243 100644
--- a/drivers/irqchip/irq-orion.c
+++ b/drivers/irqchip/irq-orion.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Marvell Orion SoCs IRQ chip driver.
  *
  * Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-sun4i.c b/drivers/irqchip/irq-sun4i.c
index b095d45da75d..54f24c08388c 100644
--- a/drivers/irqchip/irq-sun4i.c
+++ b/drivers/irqchip/irq-sun4i.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A1X SoCs IRQ chip driver.
  *
@@ -8,10 +9,6 @@
  * Based on code from
  * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
  * Benn Huang <benn@allwinnertech.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/io.h>
diff --git a/drivers/irqchip/irq-sunxi-nmi.c b/drivers/irqchip/irq-sunxi-nmi.c
index 3a5e81ddcb7c..717bb375e987 100644
--- a/drivers/irqchip/irq-sunxi-nmi.c
+++ b/drivers/irqchip/irq-sunxi-nmi.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A20/A31 SoCs NMI IRQ chip driver.
  *
  * Carlo Caione <carlo.caione@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #define DRV_NAME	"sunxi-nmi"
diff --git a/drivers/irqchip/irq-ts4800.c b/drivers/irqchip/irq-ts4800.c
index 1698cd8a43a4..dc4963d07720 100644
--- a/drivers/irqchip/irq-ts4800.c
+++ b/drivers/irqchip/irq-ts4800.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Multiplexed-IRQs driver for TS-4800's FPGA
  *
  * Copyright (c) 2015 - Savoir-faire Linux
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/interrupt.h>
diff --git a/drivers/irqchip/irqchip.c b/drivers/irqchip/irqchip.c
index 689c8e448901..0cbd36eebf3e 100644
--- a/drivers/irqchip/irqchip.c
+++ b/drivers/irqchip/irqchip.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (C) 2012 Thomas Petazzoni
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/irqchip/spear-shirq.c b/drivers/irqchip/spear-shirq.c
index 576e55569d77..063f256f44a4 100644
--- a/drivers/irqchip/spear-shirq.c
+++ b/drivers/irqchip/spear-shirq.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * SPEAr platform shared irq layer source file
  *
@@ -6,11 +7,8 @@
  *
  * Copyright (C) 2012 ST Microelectronics
  * Shiraz Hashim <shiraz.linux.kernel@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
+
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/err.h>
diff --git a/include/linux/irqchip.h b/include/linux/irqchip.h
index bc4ddacd6ddc..b86f8524e32d 100644
--- a/include/linux/irqchip.h
+++ b/include/linux/irqchip.h
@@ -1,11 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Copyright (C) 2012 Thomas Petazzoni
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef _LINUX_IRQCHIP_H
-- 
2.43.0

