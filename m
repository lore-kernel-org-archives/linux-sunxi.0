Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237751;
	b=MQ0QIVIQQAPfNTZVQ4rzVysRAcM0+QOAGNDC3gGCCpgVnqX08b38+qAvupMSscITGLHJ
	 z0kALcSQFwfQGBxROuxQSBoqwBFck9X095on0BWJZroDbVncrMWOFKtrr/CoNDt9zfdvn
	 JEd+QXdXwlIBkW3zMUj2M3rQulTsarP3XYuZ/oxEXqUQiqjGYasyG2qFpah/Fl58a03wN
	 ZKZwPkSGdBo5KyNKRbVZ6yznq4yVp2X9OMkdl0t2QiA3qtq+eg0HjiG2jCoduhGfQKsSW
	 xZae6o8Fy79M+dsd6qU9fUeMpeM3AoI05gygjDDf93nMOCz+SQyLH8DhEzi+ajX8fJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
	b=onSXn7tS8QNkq6SiuT5Db2vbZAW0solLM8/han3e6/u7QSuNer3XZeIwOrs18z4LfbZd
	 xJS2OVa9ShOkalB8Oai9kwoKu4eCiiOMC9XYYLvi4Nj00aEt3TA/ez0xmUFYLmQ6cin/h
	 Bhy/4jS3q6t0bBIgHHxy2blssxrZWLxA9BoFsb0n9TUBiSmk6TOZi3YXFCH0jjUWfeZXC
	 wV0UE/mWjUkVmkcXE4U/hGTJqrsouHoc9lrrn2fm460JOEAMlVeATxpThvd9SuYudeh2a
	 OWFm1E3ZnReAu+1sY0Ymtdf0mBUIDZ1C1wNpfyKbb3H/GlGTRjqqkYFMeXu8jlwLogw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edSiVGJ0;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED898606A681
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED898606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edSiVGJ0
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71ac798b8bbso1922837eaf.1
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237750; x=1797842550; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=edSiVGJ0sTQ2pFpkpqiwFmlgLYe0pvkv4gDdO2q9ylEW9kuZemuDkNUP86kg3CXBzf
         M+XLjeUFHBIFDupy1GZLi3weCHwzKLmXioo2oDxjew1H3CurlENvDO5mapr5oJO3EpRY
         mrJOerEbZvRI1Ray6MQpqn5Yy4USuCzLVIzs+UeujHnmPMwEFau7FsSWp3R1Xq2ROWub
         ay7xxQ3WJ5hQnkiydFvgrd60G/6HAfs2UfKMuoky8z/bjjJB/hGsvnE1UIKjFsSbR46/
         bEGwo962C5l5UZC682UxSW4a9nLms/zkGwJSDav/+kU+nPFvdwA13dHaHmNGzUXcHMYG
         LMcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237750; x=1797842550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=OSJ+orLLGf8np1uk901Idk8PNM+X4tXrdVDBI/H/ExnP5IV9VVBl28ql8zAVmRDaU8
         lIfm4kD4GGMmeugTAigl1MdvzoyZni29PeDPAtI/ErKI0EKygkoN7RABQMwGsqGE5Xh6
         4c7fza9dKj168XCTuZxveckNAlejkCZkpF7eD8StI65KJWU8CwJYj6kXbJN+mICc3NMz
         j2x5SC7WHB59hNRYke3YTHaUNFm2ry0d+DanLRjkWkbRZHbZ+8i2rsZ4vuuNlLuhipEC
         U+E7OxwLs6G2tiCwrCpMg0Kmf0+r5LHw1c09ZckdFAxrWoG85xurIwWDZzJlRErqumBJ
         BIAw==
X-Forwarded-Encrypted: i=1; AL+hErGTPBO/+Vptaw0SXByEBuVeNe3mCdD7p/0uZik19rp7DhDj4tfxzOhihkrfem+gCA51VLKTOJUfr4tRug==@lists.linux.dev
X-Gm-Message-State: APuU4Z9C4PdEnSiqNHE4ORuoUu9DdxqieW6nsr1vjYD7MT9ZZGEbAWUk
	4PFFlaO5hNg1WseyhQrxlMb9C/OwPx/H3jPu/r2y9XhUfEFQ4AlVyiGy
X-Gm-Gg: AZFdTZfzPIqv64kXI6NZF87CAoJ9yNmVxPoqOOenCfY6dTRsbJk35vREoQ82caofuex
	deCiFUhMphjjxUi5aMjNwVNNvwqDdHoPXS1XA1uaMquG0ybH709M5mX433sTZwcR3nx4Fv6aex5
	Av9bB7h6Lx0q4jvzbOm4KhhQjJvhOaYk8/hdrmVD9zbGrg3pCz8VjXj5YdWzg5+DwrCOk2tNByG
	CkNaTiu1A7s/i+4GUNcq/JLBLjbAuF036IgTq8Nofs2S8AJlNBi7wYIDcNpaKTbePqFLTgkM3GF
	4jbg4yCA/KEA8QM7LYI/fYrqifrkPATdjylKj78JHYQjUt6xG1JB7pBvHfxNj4CBO+ggqhnuupw
	Ij6bTuRLxXrVCqsvPT924TnyDA8E9iIzH3D4ot7T0X7HT0U5+x7JBcSPiSLEDRAETqlv99Nfzu1
	y4+3IdDznUYnb5kGEOiqMh+KCRTXldGcduZHJTuYxqJSSuewd8dyrheTsYQz/sX7LmUjsMTYgJp
	xAD35EThXsSdf1+sVrdx9sw7L4WxQA3phUVN9QnszKC6+vTaMWkeoJqSWUmT0H8nHdq2OTu2kcX
	WidV7AMgyxagrDEAWWtmUAq2P6QTReTUV/e4Kd9YWrDj2UpgXGGwB/oCZCUOJne9Tz75lClWv4P
	A06rbgKN9FWQ0rs0oQcDFb9cvGgWflNCR1+BiBZjghNEEvFYWli+c1rZgwi/vL4goay2dHDIpBo
	eptMI/ubhlkN4fQa6ntCylI0XuwSi1wVxgNRvT/lJyPrOHTgq4fhU0NXKQ+YBpIVjnqicMCyzgJ
	Uhz
X-Received: by 2002:a05:6820:290f:b0:71b:817f:63cd with SMTP id 006d021491bc7-71c623f1cd9mr6125976eaf.56.1797237749953;
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:20 -0700
Subject: [PATCH v13 05/12] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-5-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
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

