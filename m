Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012851;
	b=W82SZ0IWXtJLKnkb+oKlcEFCzeK37D/dVSRHM3estbaTlVmiWrKGsRAEjI2g9YJV6K+L
	 0sdKFqwE/RBmHzHCxecO5j52+8ZHWF91cLL9Kb6ZWbBwKKWv7eIfm062e3M/xTTkYa0a4
	 7xirYnzzuqdQvWljkSUjySgvK+mhMoF2yj1H/yOzaM5WzaIsURxV0e3SvrufIyDlgOtdL
	 n6YqkeEzOVuQ9pyV9FjslMDGyZfneLT4L4Sh0DexjX31bD5R5r6B0JxgCBlrqfXHsFaB2
	 rVowdlipz/Je5P/8RZ0WlgiNEy6PuqzU9hk2vdZV9Y3SNcP2aJIiUbsG/VCgGR9u/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=geLEtaKLI2wCgXkp00UXjkHXLh3IW1+gghxjV5AF9RGfIzFj3aUN3ILNQLqm3sFDeiPz
	 gm+eavkjSGp/Tt5viZqplrP+QEsz1ASMbKY86a2AxQdhdd9OqdEo2N6jFskrwFCrbdVc1
	 yp4iCpIN5MW4cPBy7BY+VG8UJ2xyriXQsCFHnUxRD7FJ5CQMm4/tjU8gyH+eUc0DD3NEx
	 DKSHdAi5gpCFCLaR8hMvvibmPdVubcGKsCQPbiUgvYrWgj76CSuGXCG0rxYPr7e7W8XLz
	 bav7f+mXyw7JP6u8S58J+RBBfpNpa4QfEqAt369c79jsfGILOAnNC2dBWEEC1rryCuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aM+/lco4";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721C160A381C
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721C160A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM+/lco4
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86156cf8a7eso716233a34.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012850; x=1797617650; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=aM+/lco45S7nDHCqi0urqFqS/XDq0TAX1ibtDrdpOBBx14zjlEXu+4KZ18bBVZBRo+
         OgL6vyvsfUagM8CEFXy/af9tEsbaZpAbJrcaFJSgu9zg8aZH6LGh2P9Lz/4TAa5RpEJh
         MvSvQ9ExnxrRP5a8gWJgJG8ebZip9V247RuakmfFEyZPrcd0uzepgIz0jDhVrZ6ohyUd
         htrwOlfFjxUYTjl/9K1UNVtQGxdGZWtOYEQ+f1M3iQC7g/cQwL3Q2vkOUBJbsVDpypgw
         ft6cyQOuCUDZNoHpUwSkpsHw80mZKZD5YxK6C1mEXgWtsEt04m3L/QoDKXKTux00BsPQ
         HLGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012850; x=1797617650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=Ce/CNMZZAQcksWNzn70G7aOy1TmV7tEmUdWoCfZ0zOJgNjhVphoqTw/SVSpRi1W5SD
         elzTooMG+6iGUAFCdv4mRKie7XBvBtyvOTCZqQBDhoRhRX2y5wWw7t8XXxE1OoEtshuR
         3rYwJEkkH2dR2Y8T2oKpAUVTfrxyamgibh+Ub/vdFjCvwEd4jaiTE4jacPD9PwZp5CG2
         l5YHHt5GlyAlQ0PSAY7rj/1cQNhoQ1kCInpWGtdTbK5/mSmFOyKTqFmO/T4hyPG1lLEm
         fARwPPgzuX1JXrPsBSiDj+Zdlrv5BWnsoZSYGY2os7bjmDfYL+9ZHkyKM4HyLXU6/X36
         WUTQ==
X-Forwarded-Encrypted: i=1; AL+hErGC0y8efIweP79+1g7qqlnxYdjIK1sHZ+XC9xsQP1sFNYaSvrdSFXyG+EtF+M+5aXdsaeJ+fdPsWLSN0g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/wU5rSN5UtCNYJKOz2TwUNuQYpqthbu60+dm+RIO21ky8ITaGE
	vA7K1bNLt+stjDQCsS6SodY5NHU+SR6C967FLmHTeY8okG8uJtokBqvH
X-Gm-Gg: AZFdTZfUv7mIoj5bpWdpJ7fXi7womkg7GJCDj6zoCsR6XMJNr6mTb+7Ps6pM1UkQgX6
	pi/jRkYLwixxI3mH2V7GhTrwSDPi3VzUgwAuoF+8njZdIYRiXaRmWfJYrS2SmPT+sG8ftExo3zp
	OJG8E7pQlZfN8YdPpoVge1dYoPcF2LayxD0HRPsWR/QTD5c5rBARfCGqSBHOUFq2bfadSSfF89U
	G5b5TVi1T/9Q81rHrr3j4VSf1Momf0Pe1vZ/EIDyLnzaqZKWwKHtwkQNQKs0ktbDaw6FOUraU01
	2wFCu2wLOXz0JxhNyWBiqG2yXiMRhYzLLxgEiKNY33kQZhBevSNKL6GeHdPsJxDFzGZzHumjM3q
	ku/FT2svsPXWQ8SRoTDM3a4MOhxiHkq/nYYdkP97N3OKE7I2RPzA639T37+YHPEuJCdoAkVUdzI
	XVUXw97RD5Tb2VEN8C8x50hyEhAKrEb7iVT12pNPj2AOEPvilfQH2RPl1Thri9A6LleKH5pXevh
	5txNR6r/P1OglGQwlUTuqGZWBwU7TTxEeTAdQh/pKBk3aLZELh678VfdHFRIh/CDFQNKaTdLo4I
	+sWoQ9xB19Ymy27hYyKCZMcoxLet0t9RZRkuti2z/h8WQZduL5aOn0mTUaTXTTRaCUETuQnOMbe
	kmKi2TpAqiunDUOpBS6s10k1wjzdi3ajw6oz5jB2/8e+c3xzrc2SdTCReSF8S5VpS6vRWvp+SJh
	Gj0A2JxYJsfvVGmHRa8OQgSsd++pMpkEPqdE2rWSiwQimwCRnTWh64XcC6chCLi9O5f3vrAL5HF
	H0=
X-Received: by 2002:a05:6830:25c2:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8646bebf83dmr42115a34.13.1797012850412;
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:02 -0700
Subject: [PATCH v12 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-11-baf5da5c300f@gmail.com>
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
index cbaf712afab8..ed1471da648a 100644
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
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

