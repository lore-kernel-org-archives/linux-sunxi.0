Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908331;
	b=FU37TuNIBoY4CAbnwAcDcKN58m9Za1kNV3G4njpnfr0Ye7irN96fqvFF80v75jQ6MvNn
	 x46rpceDmoW3csx3skOxEa20uc3EmX5+xsMg44Epeg2ril5mDOCCl4z3Qgb2OyBDoKMAO
	 ucqaTSNSzEiMEq7Ux3PCaLpQjTW2LoiCffVUurFBE2rXNLZlLkZUnxa4aqPs2FM75i1tw
	 4/h2vATOgy5o0XHO6WhHj7gDYV+GE/+TNohixzhZO2c4fl+kpACREc2CqEulh8aOnRJ9b
	 XGHU+37z6nUTtd9soZQ6hEFcoY9KI8z7W/tIe/+rxYDmw5Coqb6PWHcuA96eBspaE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
	b=LqJJgCEd9tu1FZ9N0jHXeOnktjUqsCjOov6ONVs7kavb6zg3dpO92g7UFuPhLsMFQn0h
	 +ZkamGrftsZDb716xGtg+KgIanuHYWUVzwDPWgfeJzmgrogupP7XlhoXlStmo681GEx9/
	 FUGJpZen9sHOgkfCaviMPafG4gO0G2qUyk+yNqto7BfwYmbyO79Oi6XEuPlZ72Vxj9PmH
	 MhktqtCgBWHJ9wsH0eGu6qSrI5RES2RL0im9Exm+dKN3uiApCAt8CZ4ZsaMNL66nFCCTG
	 uIYOJMyW9LZ51QP10Q3MIq8GsuQr3S0JzvqkTtqyVxEhJufcFQCqkinCyvHuy7bZM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zy0lEsZd;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC17606A323
	for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 23:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC17606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zy0lEsZd
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3866a784546so12943206eec.0
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 15:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908329; x=1796513129; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=Zy0lEsZdLDZudCGi5B4ztk0fIqlR+wsMnFtxZQ//kuFQB8FO/C0xOuPvGY9MvQnKAV
         KGBzJ5XutaRzo3N7PvZDHgli+IofMHrEuN1QKBXdPqweesI7vet5ivdLWWn2Nql4n36k
         bYkW0fuD7W/j/HY3kHzKzz+CSUUQjukzP5cGkLOd266SnhyZ89z7z/U1WrpR7NZoSDIy
         1Trl/Dbkb3n7KVEOokD5+z8niOIFAOHGSTDlGQEv2if941jLi8xtpFGaSfqbWj8Hr4tX
         4i/DZ/H6zpIxPurkZ6kCoMIdKvOcgpEtQbJloP9wdRobGBVp65l8WmJ9h119q/TpjDYp
         wBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908329; x=1796513129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=AUkUYUrGKycVs7CrXA6n+L45gt3nJCKY+441e3ZCaD1mYeHIskzgTOjLzOyUmWTGY8
         3E09bMK/GK9K8KaNosFt974ClUF81wqp4rBrFa6VO0I5u4vQ/2UkaxvrK/NUrFVCSzM9
         vXosKbfTGVq9FJlZp2EhSTG68u3EI/K16PXP2syes3LCFB22UKDLWTbcdqhkwXeIvVrF
         WfiXzP1DNjjwCFm21SInP514+GN1FcuJ+pWYxaA1BvOZNp5+uToGU0DZ6ERUIx3n+/+x
         wk1hGJubLeQtvCE14+IlSJDzi5lOD5a35QNu60IvTNDgtL/BIAcww1C4ae9bgjNPNYDI
         J2jg==
X-Forwarded-Encrypted: i=1; AL+hErGNInHKbgF9muaa1QZLe9KP6kMIi6Q+N7ei6NonKWOgtuKjF7B9XCJzjuYx0F4x9yar1thbvtToDSGTtA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/gITvjpQy8BXgQILflhjzoUHbIjH8jYAlWI5eLbMvUM2bi8UyK
	ghENcBecmnag1vO9TFu0pyylMoNBo289JsHc+OpPXhiG4Z7G75lxA1dr
X-Gm-Gg: AZFdTZfGl20jEX5DCzyRxzNiUwfWMmrClUjfP5dOTBeQFos7TgzaYbV9qRoKQbd/wIN
	F5tSU2RvyqQzNPVOASLbWF4PvvJ38NK6kk0BZMF4mmci7e1oJzv7ozikvP0C8iaTtC0YDJmS37+
	Og0iQeyIF5DsveAwRGoDhjirdJh1YoJS4eBuV+KaqP5a8mAuvEG0NR/+bU7ETq3S11tnWcv66Yk
	YDe1e7jegnWkSvw8pREp6GUwNVWTmlD7j1omKDZfz8FDpxu9jF5je7dwdZ7eXUVs5aJ/ZjY2L+m
	S5Y4TA9n95ivh0Bs5HOcVXOBy2Uu9EAzoWR5HLIu0RN96xjIL0JVH8fMxWzS10LdAOCKt7Wl0Bm
	xbCZvpyojoo2PQeqZ99orazmWHPAKV5u2Ov61R0JQPK6Fiq+qrgGMCFuixLRzJtbMKJdOsSMZWj
	2CwOvaG9j6/yr+s4U656DCBbowy21R0GUwNTjEMJPOlkkaWAMzCnDJmw2t86XsA2RLqwe62/rZv
	ws2SEKey6z1cyaalIV4wrQWVAYTNXUdqgckTCmhqHoA1zZuRfrdEQkTqo0N+MatSPTBBG+2UIL+
	XOkbT5GbMBjWXsDY6dgMf/gmPKi1FA89x1D3IMIDFVkleGqczplcGnaGBkTYxzwI
X-Received: by 2002:a05:7023:b18:b0:168:3243:c937 with SMTP id a92af1059eb24-1b5568bcb9amr34237563c88.16.1795908329304;
        Sat, 28 Nov 2026 15:25:29 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm77413157c88.6.2026.11.28.15.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:25:28 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Marco Felsch <m.felsch@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
Date: Sun, 29 Nov 2026 08:25:09 +0900
Message-Id: <20261128232509.3175087-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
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

A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
dev_pm_set_dedicated_wake_irq() stays attached to the device after the
driver is unbound, unless the driver or its bus clears it. Many drivers
don't, and unlike the I2C core, the platform and SPI buses don't either.
When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
already initialized" and returns -EEXIST. The same happens when probe
fails after setting the wake IRQ, for example with -EPROBE_DEFER.

Mark a wake IRQ that is set while a driver is bound, and clear it in
device_unbind_cleanup(), which runs on unbind and after a failed probe.
Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
device is registered, stay in place.

Drivers and buses that already clear the wake IRQ, directly or with
devm_pm_set_wake_irq(), are not affected: it is gone by then.

Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
unbound and bound again through sysfs without changes to the drivers.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Dmitry suggested doing this in the driver core instead of in each
driver [1].

- It fixes rebinding of the platform and SPI drivers in [1], for
  example rtc-snvs and snvs_pwrkey, which I tested.
- Only wake IRQs set while a driver is bound are cleared. The PCI
  WAKE# IRQ, set in pci_device_add(), is kept.
- I checked all 64 callers of the wake IRQ setters. None sets a wake
  IRQ on another device that has its own driver.
- Wakeup sources from device_init_wakeup() are not changed. Drivers
  that check its return value, like rtc-atcrtc100, still need
  devm_device_init_wakeup() to bind again.

I'm holding v2 of [1] until this is decided.

[1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp

I used an AI assistant (Claude) to find this and write the change.

 drivers/base/dd.c            |  1 +
 drivers/base/power/power.h   |  3 +++
 drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..06ebe7ee8 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
 	if (dev->driver->p_cb.post_unbind_rust)
 		dev->driver->p_cb.post_unbind_rust(dev);
 	devres_release_all(dev);
+	dev_pm_clear_driver_wake_irq(dev);
 	arch_teardown_dma_ops(dev);
 	kfree(dev->dma_range_map);
 	dev->dma_range_map = NULL;
diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823aceea..e8b7611ec 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_DRIVER_BOUND		BIT(4)
 
 struct wake_irq {
 	struct device *dev;
@@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device *dev,
 					 bool can_change_status);
 extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable);
 extern void dev_pm_enable_wake_irq_complete(struct device *dev);
+void dev_pm_clear_driver_wake_irq(struct device *dev);
 
 #ifdef CONFIG_PM_SLEEP
 
@@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device *dev)
 static inline void pm_runtime_init(struct device *dev) {}
 static inline void pm_runtime_reinit(struct device *dev) {}
 static inline void pm_runtime_remove(struct device *dev) {}
+static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
 
 static inline int dpm_sysfs_add(struct device *dev) { return 0; }
 static inline void dpm_sysfs_remove(struct device *dev) {}
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0fa5..6280c007c 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, struct wake_irq *wirq)
 		return -EEXIST;
 	}
 
+	/* The driver core clears this wake IRQ when the driver goes away */
+	if (dev->driver)
+		wirq->status |= WAKE_IRQ_DRIVER_BOUND;
+
 	dev->power.wakeirq = wirq;
 	device_wakeup_attach_irq(dev, wirq);
 
@@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
 
+/**
+ * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver was bound
+ * @dev: Device entry
+ *
+ * Called by the driver core after a driver is unbound or fails to probe.
+ * Wake IRQs set up without a driver, for example by the bus when the device
+ * is registered, stay in place.
+ */
+void dev_pm_clear_driver_wake_irq(struct device *dev)
+{
+	struct wake_irq *wirq = dev->power.wakeirq;
+
+	if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
+		dev_pm_clear_wake_irq(dev);
+}
+
 static void devm_pm_clear_wake_irq(void *dev)
 {
 	dev_pm_clear_wake_irq(dev);
@@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct device *dev, int irq, unsigned
 	if (err)
 		goto err_free_irq;
 
-	wirq->status = WAKE_IRQ_DEDICATED_ALLOCATED | flag;
+	wirq->status |= WAKE_IRQ_DEDICATED_ALLOCATED | flag;
 
 	return err;
 
-- 
2.43.0

