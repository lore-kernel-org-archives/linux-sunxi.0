Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931633;
	b=LUvgL0eal8Tu+xwp2jE7bsRHEjZEuDuV0Um70Hz5KKeiAkavt2SHhux9YPz4msMnRKH8
	 72H5OmYJaqKqcub1MUTCS9hcWY7yDaTIlujhHn1hMOwrrJg0kf6N2RFpuyTX4pHED6mss
	 i/NCjyoA7BsIB2eq1wIBIVt0sSmbQfDHp20YeO3K+J79/yK7z4qphNWy3jCRXDm/YeJVm
	 Iz1mGn859PwjkxGI6i4uzCVPAIS7M7m2hUdkoCNElU7nnFQFlW5RN6QZB55FkYngegSOJ
	 NFPuu9IbtPVU7j2lkcpGDc7HZKuCX4yMSGbooZaGvWMopsAPEVtbi+jIpT6OZEmr5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
	b=oX8+IU1D/UF30Zii4GgPGvJha30T+5LWzBeFvNI8H70UeOjQAUhWS+RiwnsKOfslJqlU
	 86EdhVIq+82sOrC0CLUknPAcNRKtYH1HfQ4xDKI3tFGzGXuamTz3G59DzVXhCD/bHz9yY
	 qgnSsNCzx2vStFZ2uukUg4eo6MC//25HM/s7ecGiSOSeF+z8m4kFt7imOlXwmGcVdoWd9
	 1/wUmV0X+Ge66wgV3+oVp86yosf/xQg/nhr9JTFS1MXvSGTkENKFqRSywyKOzTxml/n6n
	 UOGDqnLvfBe61IGCs5oveOfhg14IGoTO2Mch2VVNLJWai74Yzls+x6QprnO7CHsPgAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgwpDJZM;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18E0606A31A
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 19:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgwpDJZM
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so107728f8f.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=DgwpDJZMYe8XUjaBc1hngjST9lD/3ggXxAmGeNWKMO5RNv+s+zKOe7l9FUE7SbvQ+K
         6nZzLFZ/jQBmmImhK3AcU4YA8kTZg2kWFHTJpnOARHWGalTH0ouvE68uhi2uywf4+X4p
         gwIprCBGkzUK1zzNLDersZ5MpXdTlXRPsloaR51b50GGbPv0398XlunU0H8xSmk/wgOM
         f1yeuIcSOrBNMqk1GQuuhRjvWatApEsLg+o+yRieTpuD9PZKWDa+ZTIUjlWHh00xYkbW
         B5NSPCoxCzoaQo38OWDRV6vn/eQtk6uJnFb/2SHNBpuasuspjTkViovRJmKTNIjfRS4y
         l75A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=SDr7IhTa8k+aOkq+g+0OK4YI8OJqqWt/R9+NCabTjQg2fxMlppKMXZKyAWg6i/STCK
         armDpR73D0S10HDxD2fNpMFg98ZC4BhEN5EIPijnEI4jrYjbIod0+MBhVJYFGaXBnzQ2
         Q95bzqy9fR0qlugOeQw74EpmSA3tW7+dZARgAMBZR7u0kz6ciUmf7EkLc6yI87SVmzLb
         CI/aPKrmibyAL3DxMLCfVTi9SsGFv4EVjpgtuwdzRpKC7U9o+6rXgoh973zRjEbADys1
         VusjFml3rPINnw5F6kJgpavBstczA6xEik5NXM3EA2MO6HnMjsENNjvc8MQkYd69RjDD
         YJ9g==
X-Forwarded-Encrypted: i=1; AL+hErGiq/BPJWpP18b0Paa9SSPBRw54dTHZN/ELnChSUNPQmClSQJkhnGFbMnkickkdosh4mbRiJaAhdxdg7g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHXv+eOJCP7HzlrQqF/s024dbNr7DS6C3ATvpnoBv++jWaOmrLL
	0/p/50kRCd1rUkUw65Xw2YCkHJ1qoIBjoluHOjsN9O7PcYwC/QBcAuov
X-Gm-Gg: AZFdTZd0QsUu3eJOaC7hL4LlcceEVi+hBQ1NFq5ihrbbpJjgntyPBamjrv4yEOxTsSY
	CtajqocmmKm10+Ox7UF0IcwnBkQoa5OohPlKvebTlna7tXz6baiKouL88z35h2cXNYb9JYm+oWp
	PMeHvezZ7G94uLRzYyj7ABZAPan3bYn0e+E/Ot1WcF+G1/LYDJOtDNceJMxCdiZzk/EmXnfuVmo
	m2LGjEuSojq0o8VzZTuxSjkWKhkUvFNTkko5/u4pTNfG1HgDx5P9Bb/Lohyht+o9CF7SzeVQ7eI
	jItBE6/Hp3iJylAzRGnJgdrxy9fU/frRxnYF1YWP3av5xm38NqFFBEYaVG2zAKVzn+VKBkRzwAD
	h1MASGcX+VaYDbF5oFSWOH2anvUkxJ9G+V4cs/nXxAl54r8Zvlr/9jVf2ZCcOKDCLggGA3rljLM
	ksnsg4/vtMBC/fhBOB3aL6+moyEt8lgCBx79cfFBZdPKb2ViYf5mE4vqzkd9Bt7hSZWeTUvzOHW
	prfhknvehMT9gtHoE6/wZ2+ctM/yKaUAiWE+DTVrUyMfkrevkQo7CT/XMn4g3yRKxBZCislODdG
	DZHtvBjAntVu2e07DUdw68xgLpJgCuAt4BuM/gdbOKnEROuWI/UnE9gil+TKgV38bgEETrhy8Ch
	iCPiGsUw/bxdSMjIgUAHt2U7Fl7Cw8/lv/EUmEy7K/hEJNbCTVjb9jupPqmErTfkRQb6YRWp7Xn
	K7VA64esxPXQLHWKmzbME2bIeDf3PeSIMpmMXs5Wn8YlI/A01koV1NY6sgHLFY+CvjnAg8EYcPX
	OVErsBgz343rsFDCExVWKV6azk0xpNyeHYxxxXwAEVeAFGEjmw1FP7s
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 7. december 2026 ob 17:09:47 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
> needs the update bit set for new divider values to take effect. Set it
> in ccu_mp_set_rate() as well.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
> index 7cdb0eedc69b..e1407e439889 100644
> --- a/drivers/clk/sunxi-ng/ccu_mp.c
> +++ b/drivers/clk/sunxi-ng/ccu_mp.c
> @@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigne=
d long rate,
>  		reg |=3D ilog2(p) << cmp->p.shift;
>  	else
>  		reg |=3D (p - cmp->p.offset) << cmp->p.shift;
> +	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
> +		reg |=3D CCU_SUNXI_UPDATE_BIT;
> =20
>  	writel(reg, cmp->common.base + cmp->common.reg);
> =20
>=20
>=20




