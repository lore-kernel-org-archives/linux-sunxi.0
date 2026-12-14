Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237752;
	b=CQUbcYOYAK1fI5NHn7PctjL/iB5M5eYevO4R5kkra7EEpRTxbmakhNas2S+J79561gdY
	 N7Vz9yZ+dn9zoXAtIvvLGsXvOBQYYXI/eH4aPREp01fEXrOTA2unSY8c7tht416Gk5+hA
	 1sh4tXk4YUh7aRAZ1XSaGX5A2Iy0H5hy/57FQJIzbGeqfIdgIFXRKruYM9HUtlvS9d8w6
	 E6VTezK1tT3bIn9tPtWjU+xWFVEuBc44T9y++EWdm9ScFAZzEa62CtD9NWYmYKErYc/iR
	 BuKBfwq0gAqXRmJMAfL9+WYSvpiiXLQooff7PKWD8OSItZQBdnxjjLCLB4eZbltZ66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
	b=goSl+FGV5GTJCoDliiwCARDeoxiymzYrpb3pxCZQ/7DE3rqbXQ0Wk0qrYhbwMJ1X9fiv
	 KyMyp67hhZbwWGzNdkOAKP1eITs2nDYA/HKBPkySKOkzH99L0vV/dE0AdkX1IfVl+7d0v
	 DioNHFf0fb3rB7UxJxC/fkC8jyj/3fM8zlTN5HdKHFSu8unFFl4lDQkIxaD3MIY9Ppssm
	 0cwt0VpKzPkai7+sYHYAo776mMl6tnBkYeaUycM93N9NnAbyg6VJoJEVuW650p+7+JIRn
	 zETIdUXeGSTcWGZheeVEERyq7Wd/SH7DQdZc/TUiWJHXrKKInQR+IaHlh9YidjMIbMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tZWmz/3o";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7A0606A33B
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7A0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZWmz/3o
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ac798b8bbso1922852eaf.1
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237751; x=1797842551; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=tZWmz/3ozUXsC3TmoqNPB4YE6jnX2EoQIBeOuOM9aLd3oWR1ex1XYitC3GosdCFC3K
         txBE+/dcJ3wgLKg2W+DdrdIgYaNIewISbji0b7YLx1y5iKg+f3IQxeiO5oHmTZ3OiEVL
         IAu/fySJcBDp7hEx0N5+x86vWKTHLiwnWPYdYVemcehw67CUTgYtYWzpJujgh+tNduXB
         TW5JENdz+IBoq3xmmtw4d8QnJQL4cxl3YRmkFMYFMKflCI4/D9zqImjns1LdJCmUrduJ
         Qf821cz1iSH9KnpRK7P1Dxzwv0D5BJRFrQ/xyFYGnaV7Js71Cfg5Nc7D07PCJIxRIIlv
         cPFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237751; x=1797842551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=KP2IixNJ2/UXjCy5OZimk/UQT9n649H546OcR1IlN7AByuPD5APOPhzWojjOAu5bCq
         xqisXfUxxddBn74Qp4yBVziaxyyNsORRSyFPu0b053g+ig7xy3XMFrOlhl7Ugzwf4jyB
         Xdi7EWpZcoj7h77SsHH5nbPL+7Mqy31ZEFRm1oTxjg/NB1mBmccCPWE9fa4+H5I9I57n
         rFmXfNMhhW3lqgn/b1DPaWGRDvGvzpqyRBEDmjBrDVrz1h2xYJuoJPek138cEJhomsmB
         wPBOWsP8l9By3jYIZBG1IgurRr2P4SXg5+CpGc/wMeeG0Sk8OUlLNszq4IeYKOkr9OWk
         Fb1A==
X-Forwarded-Encrypted: i=1; AL+hErFIpiYSI4uCqae6R+inRRGVGu4eI6uR4bjFssSFbuscTWgFyFHC1HL5krf1f9n4IOaJo74Y/rkGtbuWBQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8TsMmdWLs6wl4tGCJYliOWjZOB4tzYg0B4zc/bSnahoroSlwno
	lINQCoQj30OnEPh/oGzVQgX5bA9i1f9xWFLF34D8YCpG4HrMJi3BnXCp
X-Gm-Gg: AZFdTZdQoRs+80YLcmAlwgtKkfOa9CO9IzPLywcFp24N6+I5/1FyXHyxs+7zgqx1uVi
	s8n+LThzytdgV13PWBkuArFSNxaNoXfqm6Q0HOQ1t1l7LcFUd3GzcsmuJtQiMoIdL5oo/2/+d7T
	yENrp9wQvysDWKLJI+XRoWY991OlJbJ9m78qxVy7fKkWRXsBhL6LaEAMHfnnLaKgDltiakC1Ez2
	GrgFYZT+ZXgMNjd5ZOO5EfGJdgkTyYOL9/Ha3GbAJaqoh6vwZXmb3hSFI2BcHZWvBrxQwemD0ms
	EAfBxmxEKZrk8Og1gglIOeAUD6AfdOg6N1yFdPTz9IN9ET6WnNgg/fDVE8g1zF9HOXevn/ElcKv
	JgL1X0oES1qwL+P8uHPNdJPPqOyFhw4hqSnMOEYKVjnCrHBH7s1wWVpCk0EjGKXECrVdGUF1zmM
	d2h+ETa0g1vxZSGSbi+Y05WWOPT85jrj1mv3UIYBHTenRvdPXoxIPYrxBsnJoEeHUpM5xyLBiId
	Uuj+UilUDgn3DYvynAd/kByrg8bZk6bPz3bv1f7G3PB0ODcwA7l31CN+vafXi3r+K1rp0ERJF/q
	sD5AvG9I5njmN3dGS3sJd1nvYEWFyKf40R7xWTrz1t1mAvqFA/Z6W/RSOdcvHSMGZKxREwrrSG2
	T4RquYzSY9mTo32i6bR2j5MGiGcRWQROOuuxkFQlQSgX273/pLByiRk8xRmBlc0EIjdiYLB+1bd
	Hhm+lK+o5vE2yXLQuBZ5aKpOVE3F5/avslYfuXTS2UH+GZ2l2rMbD2+f5I/oj5AVBVkoCOslQ3M
	C04
X-Received: by 2002:a05:6820:60a:b0:71b:89ce:baea with SMTP id 006d021491bc7-71c623c1f33mr5510069eaf.38.1797237751149;
        Mon, 14 Dec 2026 00:42:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:21 -0700
Subject: [PATCH v13 06/12] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-6-e5ffcdff34d8@gmail.com>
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

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 9aefdd227251..d01e756cb521 100644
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
 

-- 
2.53.0

