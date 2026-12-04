Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380151;
	b=G63oMRt+DBCwMWd4OVyQAe6mtEb8y7reRhyv5y1+zyQEhP4pV1PJwjJ0Dn5OFhdfE1D8
	 RdQYfAGQeJdhdGVbsfsfOyfoJtWToCMLM2u+/fPacbJv/v99voPK5+Qd02HxJAiA5HtZl
	 5ubaU7aL5oqiSkelhIyxmaNe3srJrME7jRY7xmsSigMoJUolqad2BMt9FNm5QEJ79KgEk
	 ccVPDjm0CXFd5F3RdYKTr9qoKuQKon9bOvg9va5JlImZkHPiqHQNy1duFfvF8txl6/H21
	 bV05qO1Gr7EADVep4Txh0khdbvCUJKlJw6A7Yxk2Vay0RtD2l2kxORyjmO2NQS1lG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
	b=D/qfBSj3Gvx2UI2cEb0seq9CkqaHeGrOcpfQY4hX8bSt6O3l7rhmKQJ/z96K+rDdkaN8
	 gQihKLeE7Dnx8OHzZIBg9uBxuXyIIXAL2X90qX3cIbsR3+oXTWmDg1ACkVBWPQcQJMwz1
	 YUCpa9HaPGmwgLspeTYFMjeAn5gR/LhQBJYFWVe9q7Nt1k/o9K6lQVlFFUsvi13qQk8xX
	 HmDLf+Az7nUG2/IezSyxAGa9H07/dTmnrJa3p1kUhi83vUNUoFKx5/lGANx/NYtmbZFfb
	 KufPxNpLn3xEinka8JeEsHPK4pocRiwt0w7MhvTPgjPwsWs1+FOQRMy2nTILk14or3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD686JwC;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BDB606A68A
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BDB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD686JwC
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b3a39d0dso322664a34.3
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380150; x=1796984950; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
        b=LD686JwCpQ7iyv/GQRuTJ8vnfn+hvbDtXDCcHn90KHi9VrmUcBc2Qrdp1+YR7pJ/Ef
         jwUYgD3rzk5DwrFNMh7aFwYIM/QkLymqfLzqLFeOYPQTe/R8EPH+5b0Vko8SxtBYzQmQ
         us8gGPeI88hAgpb2KdHG6hrWqkkJZ4HSPSlDHFKlPT96IsDozQUdy01RQiATrHVvPho5
         eqnxC2FKpjYZJaAhxXCvVDhGskrJ724/MOZOBvi9AcZROcgAha9/ORj9LgKTHfdOhhg2
         BY6XHX9ozq1dfHQxAANvxi6HxdBY3HFR7jweqZsF6SE7U3l6FNE0UVzg06lCvK5u7wQu
         SADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380150; x=1796984950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
        b=v0Cmk0XkIwQZEnsKz3xc4eqJTeFQ56omXEQqST2oD3JtDhxfvg5g1xfTKYuJgh/5By
         VE4SsFwkN9zaOBwhO4RmBhl4tltFWkrJ2PoMcBUN6WsMmOk8QKohynqxrQfM0v6ulGuZ
         GPT5w3v8ruURl7JT3DW2TnCe0nY+8HM4MhirxMy95VxsZJCG0LaZ+b6gfIWF551SIZBS
         URXjHB/DOgywuQC15ENZjAcqrH6AgfHQnB5mCOB5P2BHCsRgZlUnFX3ouYPjHwyBzKny
         jhOoceVo3dY3K+K+6hfv6mMX+Pa7H5rB8r38K/wBplYnW4bwJubD5YvcK3/sv2MFWuCi
         ALoQ==
X-Forwarded-Encrypted: i=1; AL+hErGnGYMCrloONmgMZA8y62GNVz2wKLoC9f5YnbOJ9Y5+0TRubo2n3wNAY31afF2MERrzzuApdLThR1+zjw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/n6D7umnaComAkqBa9YnXWH8hHFhxlQgre+9d7GdbfYe0/NN1E
	vQK47WdM3rvqQP8Kjxg0J5JArklJgyvSN2RGYD/GaoOr1k8s+/TSkbiu
X-Gm-Gg: AZFdTZdP8aq72IIcR/tUHAEC46McVEi/v6C77tcccWje5y/O4Wluc/bNBzMsz2l6Umm
	SU/mE3b0fHnsBLDGbpNOTNKFS9kRtPnzHMv/QqcdK+yF86jJKaSJpbl7kP9W72aZmKBmI/OF298
	BWW7zT3jfFQhau0gcAVuGYRi+Lso/6vBzelrTV4VhyFgUBB6llhrNVaVgWQcO5CzTZeWl4YYlg+
	G/L99BuhpvIYRiCIa9zSWLUl/h7m1n1vLJ1q5Iv/ZGHK5s+SzhGcWrc8w/v/tB390yl6DXjXfIn
	sONiM2S6Cwz4yGhLuNm+9p3N1tzdz7r43BYF/td4DQ6985HuWlIAh/eE6pRZyJdZL+fXKFGTdkt
	SrappyUhT0I5UxO7EDhueaPgwuKN2KKZ/kP2LRMz/eOGABl1If3H0hvDSJb3Oof65rvYOq3mCir
	3aK0oy7QN3tEYsdV9jpz5wQiwlj+Bfe1rK7ES0Q5IxU2MgRBuB002tLhMz72b28VbnBWmPfxdDe
	RFCp7P5Cv+fyJh7oWhncsbU5WE1+MBV1IsY923odTG2wPqE+nfVEX6LrBKwIaObaDELw8jktNdI
	VfhQrvYORbPodL2edJwbdlNFvKVrU5f1j/VzggcAYF9vo8erQbSI9ywAA67N8y5HCwjN3q0FBRe
	rNSgbago/7o9e8ZWiY99729weGcl2qg8Q0+JzwgikugoeUglIWcnpfsPnDSs8iTKFQmIaBMWLva
	m+IiKeHzWLCNMp5PhsKX/feovtz/CTQ9K/3c1jzbRaRFC2teFuHLgODw==
X-Received: by 2002:a05:6830:4407:b0:862:a0ce:f558 with SMTP id 46e09a7af769-863f89ca776mr1436879a34.22.1796380149671;
        Fri, 04 Dec 2026 02:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:48 -0700
Subject: [PATCH v10 03/11] serial: 8250: widen RX trigger byte counts to 16
 bits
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-3-1a9fb4f79635@gmail.com>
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

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection. The Moxa setter continues to validate against its 128-byte
FIFO before writing the byte-sized trigger register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..939b7d4209f1 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -69,7 +69,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..eff164339611 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -257,7 +257,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..452851815ffc 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3008,14 +3008,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3073,7 +3073,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3094,7 +3094,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3111,13 +3111,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 4eeb8253752a..97301ef66af0 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -461,7 +461,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0

