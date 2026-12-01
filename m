Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160964;
	b=XqPIF1E7m75XlXIClQX8DROo4VVyBcoDLu7m1Nd/P+lG+Zd6zhccbg/FGcBpZoMbCnXA
	 o1d8l3lg3cSor/pzFKoobwuekfBpOPtzK8bCJFPd+YQS2KMzbSGH5MFnA4JkOZSxT+ssd
	 09HcXiA135+N5sWm5ciMdp2cl55ubNe+sGPFnXqSZ6qR6PfyewdnCe+luAMX+2SWKWj3j
	 hAdNt1o/A/HplJN8k1EMZckIz8iV61FptinlA/GIErwZNkmvqFXYLjKo48gTjyMf+hRHa
	 1tjPGk2/cl/7zjHMvYgefxdoj5OGEYipKdIijCanHyjCznpc4G6Bp6UEUBieAXG/7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
	b=ZCVGLR4hwC0KcCLdLhpbgVVeEP4kowHQPIMIPY/5mwJgS2oUE0dtLsfSPUv9c2z25c6O
	 ySbPFFXFHbcZ/HwZUemyKPfbuTV5WEUkRik4Mh0lw7qP40FbO8d1RJYNTpYS2OinuW93M
	 6TmV1oFx1DwMxSDi11E8C04fFRsM50uTE7w68Tc+Er5wsg24Edqx9y/c0L2fFsUyVvT43
	 0fttwcw4Xok1VSUc3FjLPcvgk/hEuL6vVA+qFtx1DhtSu6FzYUEGjRNcxOWBV0i7fCEok
	 dkN2sg6gPZMXNDfd8/4CGD6HHj3r77WOa6/6Rd/OUeLB0Lj9u9ZJyI8MzxfOFtRcKIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecAM5LOq;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066C6606A322
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 21:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecAM5LOq
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4bd734cf350so7138240fac.1
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 13:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160963; x=1796765763; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=ecAM5LOqCc4DW0pC1Q8qgDjQF0S928PDiN5Y2pa3YwwmfrQvUMhC+MtYPFu64fF82E
         CCBdOgsUySLmVDdNL9Pd9cHSeB2rkR8poR+L8c9Eow+GqjqLkJ9rcg0bt5fEcrnSrYrr
         ahSDA+Vr9sg28HRSR3LWu5TFT4wN2BYw8tp0IwsOuA2En/FNotsd/Zq8JgJA3QpY0OD6
         dxvYqmLPF/NcDUrdnLXNWEsRW3sAmsniHSOKk8YbmGZAHxsnKEGiEVQbJx6/m2TXQwEB
         GaRrudniF3/vlG198zKzKdFva5kB1H82HyA3C7TXmoxd0dAO99zyQprfXKoa5Wf0sOBx
         rwaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160963; x=1796765763;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=gYF7E57elgE0TUIO2HnGUIjdcRmLiAbJyqCKcRmZPA2ySp8GAgZBV+oHTj9kHcRdDT
         +ecLuDqmYWJom7v0uRtuQyoO0rYTbzaKVlKbyYJWSEJWSn7ut+NGYieepBNBsF7Bqh2K
         P8p6vgz+O0z9u9BeElnWNGvnen0v7+9MEFoHP0wkoCB8l4Pyuc0IU46BkmtPe7NFAVIA
         V15oT7jDOAEisS8/sxuLFBBeycOm+fHMpqbgE4wqVUHg349+w2TIdFqEtnNGh5pu0ujQ
         MTAesJFZjfDaSzkmdG+UkioBZaVq3TJ594yXoUG4/nl4sI8RSBnu3N2Vk0hZYNHRg7IT
         0DKg==
X-Forwarded-Encrypted: i=1; AL+hErGgVYiWSMjFqmYK+UWnq0gB3i2ClSjkG+D+R68Si6PaFd/cfsegND5Cfb5/xow0M1FtlCxnZxH3eBIYjQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Ch1ZCEYS7e20UnxXPUKjDGh6EkXwv1E1vZNumXhsixO1czNXj
	i+NHafq6lSbcySHrIGvbAJ7v9MyLqjODmSOvqtUB1vh1H8cIAaFnYhPl
X-Gm-Gg: AZFdTZcmBKdiptoGQ5TvNyBGXLqHOp1wQ+4SgJycnthFcH+AWV5LekEf61UuU01ux/4
	M4wBmHiK+ebSAjrBblYJaGbcHFgjgtipryHw8//BHjBsG15kMfw/5uPwNlnusZ1iRrM5HLoaMIk
	/8SYNSrLjDzMVePiRk04rhiFSZSWR8uvYVKxse5vgRXn1d5p/JQ3PUx6sF5s6mOc1/LMwap3Dx4
	0ZcWG4AMnCVGJq8omjBbH6fjrSmIyL5jL0BhV4WIysVM8OAq3nwgeBWufdiPMKrZX4mCJCJvqrU
	33BTAE00Fm06WSCXCTWRF6E163YeEHDbLQv8VI7twp6sg2wHlPlUQNJd+akpeoK1CxL1rgObt/x
	VX1iPYRWxjSA1a7rIy1JgMp/lhx1OQQTC3s78jVsqd/0ar5QGzC07JHNPBzht1lsJExTqrem0p5
	zUwEwzw7Kbx/UFYrxCLG2Mm7QyXO4DUMm29XNgMjmm943acFW8e9TUFQR7Lw1OjiojF65SBGwjz
	bOKZalGvmdTcv8R0+81LO2VosOAfKRyNQppjSKahhEpa1tMrpa2ZfqMn5Z37m2hHHzABCKnrl+p
	BL4WY9OmOj3t/kn/aquN/cqoCOEwTTgul9k08hUVfSGF6zwum/q0H84xmLYTINsUFks8zkFIZq+
	0OpHT
X-Received: by 2002:a05:6870:6784:b0:491:8db3:58bf with SMTP id 586e51a60fabf-4bc7d669954mr33297800fac.8.1796160963025;
        Tue, 01 Dec 2026 13:36:03 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5edc52aasm35468258fac.4.2026.12.01.13.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:36:02 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Tue,  1 Dec 2026 16:35:59 -0500
Message-ID: <20261201-a733-dt-v6-09-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-5@gmail.com> <1jik1ild9n.fsf@starbuckisacylon.baylibre.com> <4c9ea902-24fd-4065-82b7-41d6df43b082@arm.com> <20261127-a733-dt-v6-04-reply@gmail.com> <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> While you are at it, can you also adjust the LPDDR5 VDD2L voltage
> range, to match what we discussed on the A7S board?
> So ELDO1 should range from 0.87V to 1.12V, to accommodate the possible
> LPDDR5 VDD2L range.

Yes, v7 sets the A7A ELDO1 (vdd2l) range to 0.87 V - 1.12 V in 5/5,
matching the A7S.

Enzo
