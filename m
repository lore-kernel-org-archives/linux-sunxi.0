Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533924;
	b=1xxpKjN4MBRd+r72n0OeTZTTk2HEUE1W0Wl9Zyfemmfy8N1ZPt94E83GurXEEf5EcJPb
	 lrBlHUKFnTKPqTMatRPml5n7v9AVJl6k3czVwKb2Pzd6k5g3Vdj2iA/3xMaDBDmf0Y6gS
	 Hthe21T7Pz5uV4BXzuzpZYzDcBsuq0Yby/v+DzCpkp7qX4AEutZNXIOJEJtaFHNSq4vz+
	 YnLzK71TcWVUif1GUsG/ToDdb50hh8Y2MGY3mDaV7ibz++zeKEHwnJCxnE1oQyFQqMWy1
	 1S6KBbnR8kK310X4CNR31Qu6QqbY4ucEB0i+Ej6CWrb+qURbYhuDZKsbxgc0rUjSsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
	b=eR9duQKPZLtI54H42/5Jzb3lmIgakyuAU0TF8ONdfjIr6g0QfxIOt6y+uu7HIZBVc/Km
	 XCq918tqXajRQZU+SXHEt9SGuStcpu7SWXetDmhIbZQbFYKAdudYpWPkamIiJ6gvzGCTb
	 bfgjh6b7qnZ0ovVJEEKLMt8v3PlLJh1k1QUyVtkLXw/eTNqF2N5X3PzY3B60PYz4spt/o
	 j30sM/PdgP35GZ+nTRkF67DfVkCDJ396Wr7VQLqK8vStmrMAkx6momBET9gTVSLchStqI
	 2PdykFkyQ6yiyr/s4IqFlEvADuZBkmy/alm3Pa5qORS2OHiU/KUZHiztNwDKvDL8IRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIUSDdis;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A872606A69A
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A872606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIUSDdis
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86448194350so662585a34.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533923; x=1798138723; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=uIUSDdiseuVtagH3lpE8D3i8LH+UrHEu369fVz7+Qt6h3UxtDAwFOa+zh6AL/WXh1F
         IAEWAsu5YccYvpZlaoTwRUdy81EmGdjnam5ZRPB4vDFlLCutyvj2GhC38D+U/elk6iku
         FGLvq2vykxZE/LZGLt/gtuwIkUV0itmtFVxBxL63t5GQCpbbNcK6YRxBWNk53g4GDMd1
         45l9PdncHQvy1u1OWmvEg/9+bijdINYmZ3N2J7XmTEyMDD3WHIGqtmW2ZaxV5OAyQZ5U
         uDCnL+P1eJ+4OrpQZ/aGlDFzwV1RKcx6vsD5kAqQlk/9h4+6OSPHr3oaRkYbHdd8cKMk
         sBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533923; x=1798138723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=Mbjm8kE0vUkq93ZY6tFP0gPVnjwifjWPECdRCmYKiVRBJpUPeBDfcMmhITfH4GNYT/
         64JDNhAzEZqkWgo03Y6TGIPYWqYumU2QhupruYoOMRjypN/DFrPGxoFIc2btDtrBr4eY
         2cGaHnkmZiIujpPaZlZAd5STKSdCLo2ZqulNhxWHpSM+2xEqboYVKCsiTBno5dmuHVE+
         FR1agF72UNi+6YH1ktZD2e2H3AvpziEjgZjqin2mgzqVS5iPlQjBr7VsGiNIOrCdVi0a
         1tRcnk6bDO9U6Bfrps9vVzKBwXgZZRr6c26WK2O3VNSVtBYOQ0U2vo/GJlijY9AZCC65
         Md5Q==
X-Forwarded-Encrypted: i=1; AL+hErFQMrkqrCB/DxeNXwaaAvAS8jnhIR+MR5POe4YR7He4eXc3Hd3moJI6kCOBcqt1IAc1kh3IWkICjmZ11g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEn26BMVY4iPWzwPoo2oC38P5XBL5+++3lzNw6NCbY9I/nOILYJ
	7pStyMXC4lvDRKGy3ckACn3ahAc+M6oXGEajaEClYaDRmCIFkQDU4GEa
X-Gm-Gg: AZFdTZcw8PJcRnq9F4KXbzqcS3DALoaYrm8j4CQrNVtyqopgmLMmFidJKVbIuwVvt0d
	ZyJ/E4b9Tiq4Ed66fBvYT/1wvcC8SUGzJdMcXR5YwhhkQwmuq0OnHkAkIb7VJ0K90HpVFOuC8ld
	DPmpXlYwh895F4fxJJ569kDjBtcH45VfP36i7JWB1nU0svhO/Af82jKyERGuNFuCDK7pjIFoZW7
	0sOS2yyRAQdMvdiguAMzFaRN5u6ENdCvW0ReBFDfDnM2RYblkFk6yDyQ8tqMPi/eWzPdLZAyi2N
	rreTRR4OEnn6GSVdeV9r66rKv1eeBIPzpIZgC7nUY4bcwuLkJqs2VEeBrNXpDg7bQIHuyB4GfC+
	Lh4I5V7Efwph1uRqIRWtxJl63QeUUoe79RkFLBw5sQ/2tFYBxD2DIFZycdbanpYw2EBr4t/hg16
	gRvk5Z4lFyWZItLbJR4cYuNwNEBKMBJEenwBV5vGXsOJYSBnE37lneqUGvrSDI0GnaP8Zzs3qqX
	ZuyUUI9foHcHKWBtx537tLnUV/YUw/ELKKDnuAvsqxFlpwXMvntfURu82/PTfDqluFzjhuzFZ14
	bf+0Ep12udPuZocl99b6QtbHtVn/54cferLqX7h9XAJhMIL/zeZbfH6QXZQRHP54X8XxuRP9+D7
	MgMIPi5XI4BiIxfD0Uacu7V7mwNg4zkeVJx057yUHMvRCiy43mSMScqsiElIzHjb3VriufpNl1T
	U40m/PgYVSoVjNQXzBPm405JfzQ5LEMdrWb3N7ISNJ7ko0+jqgwOd9XCU2792whfMgJzh+TD9c3
	8w=
X-Received: by 2002:a05:6830:4408:b0:866:14ff:2603 with SMTP id 46e09a7af769-866304b6025mr2420982a34.22.1797533923629;
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:34 -0700
Subject: [PATCH v15 03/12] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-3-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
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
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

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
index 92710e1ae7b2..791100b3001c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3000,17 +3000,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3018,6 +3016,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_serial8250_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

