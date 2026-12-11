Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012845;
	b=f56bwAenahhB5niT7hwr2OXNZnyAn3Rzn2X6EHUq4ONy8i07iQgzDYXnBB2m0WEHYnJ2
	 v8pyAhce9inAD2Ma+XX0UeTipnKrRJiB7iHZ8d0bm8AECXSF44cB95QoCF9cyEr9jVxap
	 6skUyEeyxumfc0wcTjV6ceYR4G7HxWJyUzFhmYJnJ/OmX5NqZ02YujQWfbqwgiHfsBtld
	 CugEgzDUJ+HJUCuLDlAlb8nfHd6jUwL6tofaiSwGucHnIcWkATd1nz/d4r37yHPhRMu7N
	 Uq2HRxpifTAH1nPqPv++dHZgv7neiP7ZO/dfuPY71SOd8ossBqujz00biiUOSeH8IvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=YDLq39UCPBjw8Q/JGUSpJBhHAserSoCkdT2h/fLZOjEGikI/Gn1F87CjFh9NEDftVpHQ
	 PnN0iMBCe016Q3enyTlKYeVbd9a1XPhEddjFqOUwhORMU9oocLKAbiweDDh6V2Y/Y5+mg
	 XsiHTOp9cQwZq+YHDmeF9/ygD3sMaJn2zUnaYD7k7c3J4cXL7sIi28QS266NllwTMtdxX
	 PpIPPxjXElkiulRUtvR8r95mq8hC88mQf0L3YkmW7z7hE/KQKTNcR/Fsq3p3+nhhKQvOY
	 miwwuNAF+ABpyLM3MKHPcmBhp3oxupw/6FsDUuOlahGrTOl5bF5v++j2PtBqrGgVFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgPdkDG6;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161F8606A6AD
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161F8606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgPdkDG6
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862aca1ed4dso507508a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012844; x=1797617644; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=FgPdkDG6fyololFc+Ri8/3rW7dsVmsimUQxf5wjKJ+G0bSlDNvw5n6Cp64a3TElOd6
         Px7W4eHTzFHBU++a37h5aTq9Qxg7SNZLKPsCYsPYkGtkrG0xaf7l+Qu/MiV8d0b6Fs3T
         6CXW02X8VE2Ltzk6QDbtxqb5nu1zhDlDIe3AbduXDXiWB4lvNhSgdJjVaT8fdEZ3vnIe
         fhV7ZnkDNfSy3/U2mu883meNfLq39eaEWwTgtl7AwYKV62IPhb2/80OQc8nijInx7oAS
         mFIgUhy/UfgSTMNLudOXPAVYQXF4hURTFOQPzgUVV4vrXSr97JSE6Yz5KHCu+YLJUzGr
         b3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012844; x=1797617644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=iEtRG4JJI16lS9eKeAbhADgv4jpUVQTcFuOhpMnLU5IbTf+PLbYaTiXrtTxWvaUCyv
         dUyeSN/YRB8RrTl6a/UCJsy35xzlDd/wVZaAW2tb7ISxfzHhUP+A13uGYuDATznAlgf4
         3ohVV8cXSlYakDJ5kBuAa7xVsKJwzqvdyEwr2nIFN0vB7Viwe5rjfa/5CiKgPY7k3l81
         tiAqB3ai0BKuOELxFRWKn/n6UM49+V5y/5FfZPgfEAxvRogr8jQV/LnVKYJWUVfQvlYI
         +uiRToZppPelZvP/wxIjW2rj3gixLUzi7FeG/ExnZZtUhvfxPa+ojcbe5fwSioyXfuq0
         pWzw==
X-Forwarded-Encrypted: i=1; AL+hErGg4k2MBgSQZ1IkfJHUigUhyfbmh0z+AYvigGl3UY8Xm/bizEoJo/7EJKCHwgBKNrdarT5KBDTtUhuzvw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Wejgrqy8HRu1mLooNS99d4RwWuM5DpPjpQWqjSlzml+R5msSg
	/3vfSHXql1T4Bl2zlBl1KeFhICpX7dFKKNprWuxCF7mZGESO9IOlDlS5
X-Gm-Gg: AZFdTZcB8VvofeMdrnlZvgk4d6WZsmf+kJmZ2TN5ZH9jnSRN/PU+5zE+2KGZ6f4bgs+
	Ly59c9an6QG1MlCvlffeOsHSvzEcG5Jt47yWu8TY/MzE2hktC1mqO5Vq80RRyKKtjo37A6DEMp3
	drOIvDCGJYUVFL0c9sxONSmqfAOzoTk9Do+/K7AtCjy1rmAmj/Cs7apee1y7z2xmRTtRsLSXhAp
	9cfPFI9u5wN1jccxMroYfwkhwHPNBtn/q2UWqkR8G1J2xSu7V9FS3QFuNpY7Ied+Zjwdo1eGPyv
	2Q8pX31EtMFzsNK2/JudqKFryCv/73qe1UnwBPDKv8OYFwyu/4Pya0biTVVh/GLqJwgaoRadqDo
	iZ9V7VwzO8pQaugmRRvBl/Snkmqvru3WzkcSBbaO0RxSaxt7LnONl8ns9IsAHJR7gjP1+mtzBR0
	TrC3siCxAUKkdkffXutPtn3nEbSX5o6ITk51matmjgsHb87DlbcIGm/rIkV3GrH3FiMUq77bDgn
	N6JaJHo26FCr3pH7KZPV3GKjU35rviRIAzPuj+OAzAtE5AQ09wqjyd/4vFecMPLa80U/RdNfSQL
	md/eATiM8GqKSTXV9kIIYJeRu+xnvph6xlTzNFYBFWlKPiMs4HQZSQSqln4f4yszcuYt6qRPq8F
	u41B6Q7PI1TFNuwP2MZ17HnkL/PC67ag30GJJXbIY31kLVPK5VnAihx8n2YTo0sludQAVEP54n9
	7lQeTGiHLbTKumZGfWpl7RZ6lv95RXOOYhRTohyEuid2lHmOaYdxMyMJWG60fAl4krYUEphA/F4
	hU=
X-Received: by 2002:a05:6830:4421:b0:862:bb95:4137 with SMTP id 46e09a7af769-8645bfb3c20mr3682669a34.12.1797012843720;
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:55 -0700
Subject: [PATCH v12 04/11] serial: 8250: share the RX trigger conversion
 helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-4-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

