Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533935;
	b=ZchJeZdfIYJh9soFkLBbbBvN9HxXnM+USHx9MhWY7BsFuf5PMJ6XCSbvZ9paeYUomUJH
	 Sx69EGaOGSHojX/+zCGqxRMn7HKNTJhl0yfFYEr+mPwDa9m4VLhiVvcLZ6OVxNr33rDb7
	 amdC8FdNF2pr55HZqLigy39Gv5cudEOHDRLBbo4v7fiLJh7Twy/53UCiA3rudzpKIqvSA
	 XU0XgfyRSUItIcNF4SWOsJk17bJiTgDViQ2FdajiLIOJUSTbeMKKr/Nx4DwUAQTpNVEg7
	 rlcnnGKK2qUGeZ+uaswE8i6ciY5aRXC89avSgRIgVh6cplNJOe6VcIv0ov3E+dvlFdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
	b=FC1oSY5NjY+Dzl/osEav7lKMEenVwUchAStik9d9zFrGu1LTisamlvu2YrmW3W9c/0EQ
	 ZM6CO48XfFrYm0XGQ/C0QC6EAX8YAO+HEU+IJuO3SuOL5M/2El1yMXTla80QwPiOwGMbh
	 KeFW4x1k5yhBXH9i0D1NnyLGXf9SDKbXLcwYNHWnpczGLeAE2z4rTXbOCXziP+5kseM7h
	 o0XMkT6UbdeMMPpUQYbUCkK1Z7qwBtU2ItZyJf0YQxAj1mn6Tri/Zn0HNFzJop6xWSEWb
	 ri7nHoJYkHKdWL+GYkamElGSPIhFnEwdNVXflRf1ymkdTkuoTkKTE+1HAXo74sJvozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGKfvaPD;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F4D60A3832
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F4D60A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGKfvaPD
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-847ac7ccd85so902834a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533933; x=1798138733; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=QGKfvaPDJWp1rkItbkmzQzJhCFhl2ljB2FNCED4rNTZcqVPoiwmA0bBCpx/HdMHIBz
         PdqMEgktNQp5HCJhOg8zhekn4+LVCySTnEjOSF3DRK0WqiKPfYNA+ElUJ1VmkxMxHuxe
         EtjOeYlijktp9wxD3gl11BAP2k9LQkYiDF/ibLBVcSgc9K2d/WEMAxOV3NLD0yQievkW
         GGAQHIXNN6qJI9BAZwLqNFswI+rD+DIswu9OuI5D77OG40neN1bmghpkOAitA1DTDJLT
         nl1sf/e+mPzXfaUro5UO4RWDIx3EZllFQZDoHlAxCqe5CFi/KgIQRkAEusbfu+EDRyW4
         CJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533933; x=1798138733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=mOcikxP5x/hFm0UGFTkq318EKF8UkEe4fHd6AXmqvQdeE+fJsv+ij8k39r0QmXPoik
         UUudhL+ZNuafO+gkCoTDGoFFmUfsUtsujBazLUqAvfgDmzFv8a/dkK3g4FgXjTtaLG/3
         PX+7Q5AIBffkOpuPSqf7eC0xE/iI4wACFfQMArGF+fNeESb4ABKtM048en/9XRbTRc/z
         CxtOVf7yjP0mEfyU7zo/0D9B5p4okctjqICX9w0y0W8QlyIrsD5DPw44HglHiw1ArqcF
         sgaxTu3F2XD1DbG4M4dt99NxEu4mo4AT1NK73ushYcsvPPGwPjOGoMxvArTCQ3xBcspz
         35kw==
X-Forwarded-Encrypted: i=1; AL+hErGV04g5VMc9nf1w2G+pxyQVggpoiASyLL9inpis12lD9rBxSTal0El3QVL5wfRGveFOY8hnocF+tI+1GQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEqd0HpdUXQB3XvRThh0ny7CYFWFk7bb+RqNvyp14Opv4r7sCJE
	rgpTOjSjhGXVa/AQ3RvX/46gnoOOBQ8FQzdRb9da4RDIDicWElqckiha
X-Gm-Gg: AZFdTZd8tSjz47JBQuXFpwtW2Qe9zOrrDzYzJBwBTA/F2jah/b/W3Y7G9XCb6y5+jCZ
	ofdDImJ8vOZdZnAPcOW1DI9T6qp6vBczn5lPK9ZwuZPLjbzHTMlJH6L0j57C8kWOoQqsShunM6O
	NyzGRkX/00E5itwjs/tFda3dlTFtfVNMXgrnYZNF8GECg1Qx3haN/gnkEhh/+wgVfXyn68rw4zj
	nmQxH4EUGIytpGqQJbLAgz0t30UKY1CEG0TCrsFUSktZeKJ7enHKfKe3U7SZNuk+YIiYzqW/TCn
	Xm/W4tC7utHRyFP0ipfS+FA8w9H25cHfO0y5ErvG58zaKpoCdgCNb71VSA7JFDvvFXIHJd2mMwW
	+X1MbcdtJsPQ93qs6MtRhLG+JVVKYpVE27YjljuygGvvdCDzV9GDGTTG1g9aZHPQL2ed6cPRBa4
	/m549NungosA4dAjF8vdjamjOLGtY0GIvHYOYlKvidm0FAlVHBFfu/PSVZ+h8W+qVCX3aPd19Ut
	aZ0nxETUwzSy2Lk25lqEb9RHLgi3ITwAxTO4kzPfLob4KjmEWNU5oHcssJ0SaIEaRqK1mhxHCpU
	Xx4W95yIrG9BXU54pnHDKGBzZIrowAxdQeiew3NV3trJ6XCimdiSCJEgDwbEkyKb6RdYkLEG9Ou
	6p4CcOvnvWx7RuODy7aUtbdfUpC9qClrlbGxRDW4h0V4GL/iObZMmUTplq/ceR8hZJAhSF5GACx
	vW6FESE71d/rHrVNNHcSOruTMy3Nxs++TOtbtULIuYjwFZhNJGptifXNtZaB5gEYa1559YXh1lk
	scw
X-Received: by 2002:a05:6830:91b:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86630421af4mr2196251a34.18.1797533933256;
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:43 -0700
Subject: [PATCH v15 12/12] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-12-61903c94db4a@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index ac93e47f152c..0723f224aae6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -702,6 +702,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -982,8 +1004,9 @@ static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

