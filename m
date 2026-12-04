Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380162;
	b=TbYKoqf61Cxjx9bpCzxlHIJPHZ/4Rll1/BSb77G8xBz6mjcn/usHwFk9HSsSe7IINnfj
	 zkgVovLAW9K687QY7jgjs5PUBsvpxvk4waYFhd8b5R95v+9KCmcESlxNMd/vI9JU39xRx
	 UkWlVR/wCtpPsY/ZrFM66XKJoR14oOpCplhalGQvk1xEEC8Ur/MeYtD/RMygkrdJCR+8O
	 pojxUVOmPRC3q2X4Wk4fKFAwKYmGRIwUworkKLOTV0VrBU3pJA8Ua/2wMs+uTX6r1182L
	 X2w0QcFDJ3eZ6JeYmCJBovA8pI3PVMlZzw4LXiZm6MBP5c08r0TpyFmpYBA7hipZUrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
	b=CdSEcGh22UiuMjHC3SOkCeRcCpXMRFvcqHfT5PAv9Px6ad+eNNAHi1uyooOe7AATkvgg
	 PlFIlezrfphw+WUGqkE4zLdALMtnqxaQQBkqYUHI0UMlpkQQ4kc+Kurgf71C6NjJnJoBC
	 nDpt6XEYEVpmnX7FH5C+63p81USNfeCx/O82K7gBOnUujkIVMmXCrgUeJT+naG1S/vEb0
	 Yk+uJ0OHmvYrFYoU+e/Dyhs+6nx78nzWCiJbrR0XPR9Ap2tC27fMjeosGdoI6FpNNpHYl
	 xwV+tjatKq3T7VN6xFfJ9JOHOIzzAO8BSixkM8oMUZC18aQc+7x9bFu3oidEmrb/zRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/7Cw5ir";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705FA60A263D
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705FA60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/7Cw5ir
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8253bc5a613so578177a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380161; x=1796984961; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=O/7Cw5ireHVWeoHdop53P6iSS/BAGYkwQbdLpgwbCBqmKTH8GNQf60v1uNMZi9zEb3
         nx5AuLIlhZF4t2+kT3BznWv8nASJzgu0FWd0ocuJdKDHuxcntPkazbM+vQC3JeB1m8nC
         TIw2OTcFddWkYRmrrAxxi82j3WB6V7uay/E9uSyHnedlMuGp1TQtoAj6/WorZM2GtQga
         kJhQdVzqPtBVCjyOKneRoroY8VPTGQsxzpE4uP6F7RymP5r6Wp6j+9ut5Wv922D2A/sY
         7fHQS0q58YClyCaOSB0h4E1xES+gCg2bs0tM9VdA57ah31RT51tRcNj7cjqrvBdC5/A5
         mQug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380161; x=1796984961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=YKWDFtleSe2b4QUAY1ds48evtLFOoD+im9tfhluDyYE3HeE6LBP/GBLCZlesL8cVxT
         i66eXlnEljp3A+sqh1ea4WaU0Txsfs8dvtnAEsmjsXPd+9SbWLzHqSqFMCrxy57bzwC3
         yrYy/3tkktbvUUB4LndcagV1FRjBYExbrd0G1BFuaagabNfqtY4C1IGt0WzqqW8FWf6c
         0hXimJ6r+obZ3ZXusvfxHZ3DSJSM3rql2r1INcVeviWHFqvsgXM2zXIkRKC7tsb5pQsK
         ccxUxqk2iFWOXyAiXZ00pSohLUJi1dMDDqxCpsHHcaPFJA1uQHyURI54j92zRfZbh3/t
         UmcA==
X-Forwarded-Encrypted: i=1; AL+hErGV9wNNoGBHOHk3vKbrFHbUAhysWMOrzafhFCGoq6yV233mU5fncVYDLbpBt0kOl4gaWy1PhPP1fi/9Mw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8tM9zFlEt9ApU0yqPujNuEm8BmC2/+qx+qhx+spg4UKSw1iJOD
	lUgBkMc8dAg72s7pyElCbxzcgLwZeH/YddtYFg++bx5Yzxl1gtb2J40j
X-Gm-Gg: AZFdTZdMCzFwJhsjy1SoOQq/ZjUWi9lN4x7mw6YqQEKpFjZy64TVyTlWr3poz2th4P3
	vdU7QvuhFpL0p+S/5iV9jYVGfj4M4y4BC198/0zweVuT05B/xJMbp6zzMDoL3sz/9g20OThXujH
	adcZIe2FT1VDDG1xD2stPa3PtXXMZsjhdLtpScvVoAwCt8KoZmZNaZRF8YysAdjEt1ET0Gdjzco
	/bdxLZHPQlIpf0ZH0xDOU33zQ0nzAMqWWesGTqupLu6dwOmgfZF+EPDWuDXuoz92sDccvEI5hrT
	6zPSq9XUku88IScKKX9aM3BEMKL/g1GdZQ/+Sht7Cgw7+u5NxQo8zo7Drxo6bj1eh0/pqp2ravb
	YAlMJd6KT01iBebhVwqDD5gJa3cA5qayDwL41lC98q1cpotcFxVGQE9/gTxYLAzki166/WL6CEp
	/wiDYOcP7teWZ5NVEDQpGM3PTN0ukkwyrb3Zdomdx/4yL1/kMjlt5skdG0WSOR+T+U4lh4I4GrL
	0Jz6SxSJscJsk0540fkPudMIIagy40Fnaf++Xhegmy4mca2ogjTDDZjv/3sdowTIyjVnFTwm4c9
	hK0pnCXkvij5zIPfXZpyCPrcsszAMJKkv7rF6Zxs5MhCO/5ZKzCYCo6AKlGxr6zCIZkpimQc5we
	2XbNA69nmBTFtoiruZW1SiWsJtL6ZjvxH79KlRY0OxyFdHDkHC0bD3tdlh6aWizCuMBf96JW6sQ
	QH3cI0Dqnut57+1y2CA4hYPR6CJ2XBWawH5BcfPuXR+QGpcmfUooy9ng==
X-Received: by 2002:a05:6820:c608:10b0:71a:fcbf:2472 with SMTP id 006d021491bc7-71bf1ad714dmr894890eaf.13.1796380161514;
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:56 -0700
Subject: [PATCH v10 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-11-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 466fafa0bddb..3ca5567a707b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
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
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -934,8 +949,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

