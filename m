Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391756;
	b=Cnf2yeIDMO8EokWSdCzfvdlIH4Kb0VXnW3/G4NSRSQDjfw/Hz1aG7CLP+0xRVKF8YWCD
	 AKaWM/dKKKpjC1loV3MBuJgZsGHIlZNtLuwPYMk17yEdLga4KQhc9lYWL/r/W7+PzFKNX
	 GIq6vmHdp6CCutmDo7oahAiormUW2ZaEmLzAMG+Eq3/1g0AS9oKg4huJUcw/p3S5M6Ojo
	 qtOg6ftt4x2kVkH+zKBCA5oEmWGpwQb3RTGYskr210EXIUICm05nFMlctmnSqGcElbKY5
	 ve1JyT3+/Q19Wn1rkwuY6v86an72S3JSFxuITn16DZL22MaPkgERDzGtPSQN2Y+iHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
	b=0F5+sU/w1Ga73sWnoZmb2ZKMRMkof60w8zaihFHrjiaMTO+WCm2I49XZAYDQOxQyVT5I
	 IxLxYhBII3IRqM2bYC94RRihr8iTsxq0FR1PWd1DzuHVICkLXRS+kzHVrB0qCWtjuPLJN
	 oyVXbnpkA1Cw3yzXKdajurQgddNH5g990k/n1LdskYWcoANg3do4YX+eKmr0fcE3Lwvpq
	 +AR0R6xvK1+zeR56Xfr/haSoapHVZqwTG0pZJrwAABaojPmajJVFFH08FDk7O1+yfb50v
	 KEgliIEmmE0pG7hoXq02DT04Qj6JJPkH/PYyf9jDFD+D//u+axN8yGsMchZYC6PTKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtLheG7;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3953606A69D
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3953606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtLheG7
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86621a2b50bso17073a34.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391755; x=1797996555; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=KrtLheG778hXtJysgbOxaXICgoWOpQ/eIqv5Dd6XWQtGZTa0QZfK2irE6twJxHKjS4
         PhWENIZBwdX473jS6ctfTxAPDufwa60VZ2zsXNQzVWPzN+Mom/a+0gIxsS9PEUTrx42y
         S7aZXtFNN0kYh0nYolCXYq8LJIVoNRPIWhPSZE4m1KYGTnHA2F1lX7610dO2AaX3EkRp
         +gKt3U0IUyHvjnfQJfhu8AVAfpjTMHxcdeONyGV4e/OQypJwdlElC73WpfbraJa8mAfo
         CjDlh0rjzGh2UQGJffxTJzxRJCgp+dZDR832JltxlKGQ7qPC6NfixJFUJidb/g7Z3j8o
         930g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391755; x=1797996555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=D55sKZyhIAQFwjHPo7x9b49zdqqX7hMRxziK0A8KyX0Y5WtvGiMEEJC82oWrR9hCCr
         fn6HcPT3HYHB9Sz4SAD+5xIwZf+h+LhebMguBiRU0I18+V4HoMpBMBzP3vFj7ttNflZ4
         4rNemjjW89TVWCZPpTHTz1yMp6ZF4tcZfPYiywOKfC6QQVdlKtTRgIoCGl0J+4Xj4Gx0
         glBDt+N6aRxL7jrqPuk2hIoKBi/ibeqZcCcXCHbc0jzsGJ8hlehWQ6UcGZIYnwanpjwN
         OT3AoDuqfuRm1fcup16ZOAnfST7g4BJ9Adb4rTJ+JX3HyLhwm4LvSpN2mQlInIPsyHtT
         LKig==
X-Forwarded-Encrypted: i=1; AL+hErHahRbM+sy3AM2Bm+yURee7f/v7LlkTJEF9w9H8bogqYLqneJgrPuEh284wg7Pzqpubo9jyn5x+FAjk3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmaBwLVDPeUJvWdoVN2Z/W+uvtL1NxUQe+IPQ29MkZrlU1eKNq
	1Tj/+0+vNw+WPz97JEIbSe+PoBqwOv9qWgtnmJwW4dU0oXlWRjYFme2U
X-Gm-Gg: AZFdTZe7DRX/PhTdLRgrSjDHjSyCzq/17yUBMu9VpKmuGNQZQbBqfU4atux5pOee4pt
	8iSSm1r1yzk7cxpMx0uha0dDIG6dbJ/bEWKzZG+hOJeCkHkG8KGQrmsF1BNsYNGKLI4oBN5NV+u
	Bh6Hh+IrhXd5//0k+q914SzDRZQsIjabKMumvp36tS8AZJ/3HKoBoPusG7YYXLQluQmA1/sAdZG
	PfqyIL+wWRrTIMa4lpbSISc3oj+AeoMYmAWMAYeIiJnVa3N3MYO8Uy/Hp6RelNif+JgdC1+ciYC
	AYmGkEIgBor+vSCoiZnij70G8m/JXSLkxE+j2wEyauyRVKGZ7P+hIeI6kEJG5naGwer1VSzwjcI
	xkaYFGdAXPlI7Wcv7ftYs8z82eYYXby/beEDfzWekiX+2+flZqTEZw3tRlLerQ+CEXclpxCzSF8
	DFZ1fGIM7mKDbe1tbecVUIyVzAjnXZVPeYK3Q5ixqfz0uTxqWZiWNJ9YXWkBdYWQXiu4KcV7zNY
	nL0ohK+g6NSbjdUI15mXwu18OClaSh75LArypZyvPXdPOnRkGH3Wwy8BbmcQ/Jiwn2UXezYT4Sr
	FAX1OjyA6Se85CvQtqW3AX4p7y3y92mzgeErNjmvaxx6wIl0Xrvy1Ypl1sftcN/gFqeA7ty7yN/
	9vxdaY0PsdKbUk0Prson3jy5/cSXzZDbHPAzCBH+ORWkI6Y4mGviAO7e2lBwZ9WKAJHJCO4rSS3
	NVZMeq6Nz+HUqqhwPgfwqjhLSDY+Jb3rR2CtaORkSphxzVgbV44BFdWwnoZG7HKeLzbmM5+oM4S
	rQ=
X-Received: by 2002:a05:6830:2b24:b0:864:50df:c3f2 with SMTP id 46e09a7af769-8661c7c71cbmr870226a34.0.1797391754931;
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:04 -0700
Subject: [PATCH v14 07/13] serial: 8250: expose RX trigger controls for
 custom callbacks
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-7-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Only select the group after identifying the port. The serial core can
still register a tty for an unknown port after the driver releases its
resources. Clear the group when reusing a slot or restoring an ISA port
so a skipped or failed probe cannot inherit the previous port's group.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2b221cfed8e0..f2a400e9ede3 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -835,6 +835,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.set_divisor = up->port.set_divisor;
 	uart->port.get_rxtrig = up->port.get_rxtrig;
 	uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.attr_group = NULL;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -961,6 +962,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	/* The fallback port must use the generic RX trigger handlers. */
 	uart->port.get_rxtrig = NULL;
 	uart->port.set_rxtrig = NULL;
+	uart->port.attr_group = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 9aefdd227251..dc50ad3cf816 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 
@@ -3153,8 +3154,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0

