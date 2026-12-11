Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012846;
	b=FuLR8YhSglxpK9jWHoeCGqX1i8TNMnOEl4zgbe9KbsW8g3ZK3PixavQM9uUckvRDR1O6
	 dySWXLW4rSmcVR2SFeKGU+mERquIL8RRTfNI+Bw0g27wUd6oqif4+FpHfIMf9svbE6qOP
	 mhYa5WHYMvE0jJQtrtvnsMgjBRmP7fd4h9drLXYNJ0K1mouDgtvdcqYTCI2SuXd8lPuhP
	 k1gkbobVU0mbr5oUTbbWKL3iioG97TPunk6nMWmrb2R9tl+Gycc6WCw0KQ3wMOH+2KrnM
	 m67ZFSOATXNs2997AJ3Bvn+ToaRNrzYvXZ5Cy/Af122HIVbxVzb1dsPp0NNHhoJR4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=NGo3qP/hAZf3u/lck6EGiJC4PUyZ5PcQN+goLdVNjfbFvw7sdwFwt+V/L5NQKoVdqoNY
	 LoZJ/piWcGbbfei6h3DmFl+Sldb0/BZrmEXA3HPp4lx2I/viAobD6NQKjlrneCmbLpEsw
	 kVv3A5IzpbAlKXpxiyqmexzF07Lq5oKotluIb9RbF+6Zp4AZCWoJmPiO17XMmXlZoaaw5
	 1/Ttu6/OY8MYYJ+sBexgJNKX6M6w3XNnQFUAhGeFZo4G7gD5xE73HH0AWvRPJch3TExvj
	 ffs0r/Vy3rHV2t1QYIFH53hg50X49+lC8JkKlwS9mmpO36tPvQ9cVkTjL45ZvhDbU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EACt+gtq;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AAC606A6B9
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 18:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AAC606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EACt+gtq
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862df509ccbso588141a34.2
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 10:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012845; x=1797617645; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=EACt+gtqxMSzD9w791EaCQSv/yEdcoYhngQU8EuNGPmxnuEKONKn1TiHiQtq0O6OtU
         iykiZZw96LdzlbBJJ7/jwwURGU9y1SQf3GcNojD9ydHcP9AlKcZZ4BW7MZluqba/z7ae
         f438BTkhd/E9GreNK9PpkucmLoeacLbXHPxbiX6BmRSC9hgeq0+2I2aGXUSU+5lbVtsC
         VlMUCAfdeS4udYSipwystxkibzkeo+4aOLBeT7zU+yj6qwwnMr/fg2+2GFNdzGJtCY+E
         ArFRchmkai3Ribcp1fw/ZatuZI4hLex7ysYYSaZWOPcT5dViFi6OUWGADogVApA3cM5O
         VKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012845; x=1797617645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=aAGgCjS2K+BxZe3hhByAJl868JeUOlkv8JpfH3aY/6Plz1ic3TOMzozEi9+Zs3qOiZ
         LqRs23RFWJyLZRL3WuaZKGluzol0bP5mD0W1Ey2VyhyWkzHAoAcIcY3AaCJXYqhUcwLY
         P3RruQPzoQ+8W++rlfsM8JWkRiJCXdnimdiWQSVCXbP3LrM0aylX29K4QL2EiORTOGtd
         Z0ia+jwN5JvbdH1OoW9SWFUYiN/b9SC6AwSYmGNE+bcsJkfcsfDSJ+0745mLGoy8tn05
         FiwsIq+KITtVS04M2jIGGWHbSryGS8ep6uCxUFLQXORnMU/XvyhGMjbXXzrEVcRJzpxW
         bexw==
X-Forwarded-Encrypted: i=1; AL+hErGvrKu41TeQDbQRzub+mPVM4V/MSskaoftxl0+MCu07iLaJuODkyr96iVQRfuhitgU0TGCxY8nhXLRa1w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9kZ1pLyvBnOaBdh9jUwqEqsKypYonat/fIduWYPaXYsp2tAH3l
	HlV933obhZc50hs1hpAuxc3XHrPmFO4aiamQyDsr8KDxrM8tCB+x05Bq
X-Gm-Gg: AZFdTZdq0/cNSewIfppt3oqhavOD0kc699ROS0US/dQwXz01rpmSEAJqL1iyz0xF23D
	Plgj6sTAPEkQrrNRwxnitZV2F+Idl1RGYD/TwUshq/Ams/PEDJmBSiKzh7JBvkZIGMFShuGO164
	ovlZKo1fKVuqTtcteBk2KSwlcTuN8NTP+S63Xj7ZByev5usMfBynIs8BsGwNbNtI/segQ4mifNF
	oH2Ppaf4Ko65b3H/uqT1oabMepO0TChmesD54KFOnfXFguRgSkLNVVB/Jg2+SbbY5o06sdL8B/t
	PjBwkAnTyg53h6K3/xCQTTe3sNA4hzkT+zN5/CXdeOuX7Tl5Zd3Gn1J8HIiMQAayPN1wwVVzT9W
	kIpEQcl/k1ms8NgeP6YwzljWf1umHIxU0fbJwB3c0/qPjVt1i8fvlrk7fpFAl+HcT/BvdYsn7Tu
	jd1e62ws+BifCTZREx1gAlLtwcL65XRTvpte0P2wuxJhJpBWp1Jk0s12FqDBWKYlhTDxDooK27T
	fDS4mjMyByp8Qq3aEn8ryldhBD1G8qg7SfTatw/DDKyoM3EauK1FBMzgOP0R3JseGlWP6TliIn7
	z0F/daipiIKjhoUxL4O7JS0h0P3seRxMyqME5XhRFYl7hILZeocfywLVuol4JjYYdlgZKYwhMkA
	e4vsXPW+plPHkMdODyTMCdz0Yi1b6IhSsk9IvtuRgnu3YY7HS0RifUTlXyWSUyWXbhU/D49uc09
	eOFC1Fw29cell3UwG07ARcR6RHNcSm+gUhBYqJJfy7mYaAITSRcR1UYPd9QaP9MP1CagDMm+lkK
	68=
X-Received: by 2002:a05:6830:25d4:b0:85f:ee8:26c1 with SMTP id 46e09a7af769-8645bf78f13mr4364254a34.22.1797012844731;
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:56 -0700
Subject: [PATCH v12 05/11] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-5-baf5da5c300f@gmail.com>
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
index cb882a388e02..15fd4647bb6f 100644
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

