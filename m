Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536994;
	b=HBYOPRyZlWjmFm5EWD9jUlUgVWV95iI3rG+RrvNNx88fC3p6XbnRBGQapmyANNmpdTPB
	 J0FTHGw1Rp31Q39F4FHL5crRrM0W3yoBQMb8tcqV4v/8+11IBd4/rW0QZj4cXAeQ8SxPi
	 VjmJhacJ/odXl9sAm8GRr/O+8GGXBRmjLCxd4omBs+wjbMuk/EiB7JQ1wNmUmF66Ok5ti
	 U7394GI+kjKA5T8wY/Ut1LfJf33abKtWXndsm/bptjuRfrgHogo5Hp208yE5U4ewJ7Xkk
	 n4qK9r5XjrxY4zFGb1yUCbAYw2HIffUmnnZO1mCqifPPB3RkQ38t517vw+87vvpbV0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
	b=alCmxbQBzFCLeWGDh4DbIaSej/uaZoZCo1pH2HWAsuNeX/9/99MIkabPqxMxlIGpnKV8
	 pkVrJHWCa4ASUMZQceul4ZR40jX7YEaeyi/hRRhGAVlg9XMGME29zRA3Lu9hR+HJQG2gu
	 as2xDL6lDOv/LwFhALvOnaUwn/Xe+VQcK+4WY9C1zi5HV5VGzH5Oq6HnhqyfK5r52Cfx/
	 P90d10+g33NS2FmsxRzgoYi/K82/yrhhAAj1Eijc2Pftctt1k3+sasFBn8iBq02CeD7Ee
	 MBYWpcSvrYpeNMKjhXg8D0iIZ3Ju3Hw+S1yoKq981RufOgkydLBDmpB+5kGDQsAPGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eAEu9Vl8;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1088606A31F
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 06:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1088606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eAEu9Vl8
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f020b2ebffso1199486e0c.1
        for <linux-sunxi@lists.linux.dev>; Sat, 05 Dec 2026 22:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536993; x=1797141793; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=eAEu9Vl8yELpioDdHN9RDO887CpeTHugW6w0jMYm6dBu8tW9YlwCttN2D1HtjmuQr0
         CnyasKPBD66zHO+IWUjlWiOgXdAQBr3TMkinLN3lTu8wjnht8NEd4Jl9VG6r0aEN3+Hy
         /evY4M7G4kJcaQ8TkgzedbPA5+joNt2SnkJ7owHJSkA/gzG8SilTZ0c4S8oeV7Gsth20
         ZJNgq3Qx7ln88Jf7L7SskFZs/1ao7VjkypblkkgI4YmWTr1kdEOZXlD/tVL/eyPD7q0S
         C25+n2+BxubNOy+4kNmkQwU48s7nP83UylllI22gtOON6ERYsp7f2We0wYlvRBqjq6OW
         ZFsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536993; x=1797141793;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=MUorUekzLKqorcD8QQe8EMZwWv4/0Qtsyebs3EtV1hRZg1r7Ny/HRa6HAzwY8TaBEH
         EDSgtPsSbhpSHa7/SrOd0RVdFY6FxcMrjxRM/UuWykItdKJStlusvvGpu5Rziayyxj5S
         402Ug73ZJ0ZdhNl/McCHwvUiMBotN2eyGe6Bd9/8N0u1SKFeKzuwUqxro4TKUkPBRdfo
         pVJ/kVsDFaXjSHXSLi2yeQToz+deonXwC9hJn1tO5ihOfR8ra06p+0TK0FKl2+jYWcoC
         5BhH21QFKUgAMP8JsJs3aKvbJFqJnCAxbyyRU8WTdr/oZANzA0FzGgpb6nC34s7aUAoM
         IV7A==
X-Forwarded-Encrypted: i=1; AL+hErHvx3pfZJIjvWEHXn/ZpLzwhYUDmXvpWMFJckAZbmmHl4ab5CoS06BJvXw3E4eWoNYlltkE2KsO5pr48A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEkesljE4HTNbNiTOdW+d2UN84GQeVxFw0MCzXExcmE+tY0xaks
	ua2JwxztIVilK007gZws/QtVLBUKbkzJYxuM+vofi44/gybIO/sv2r8F
X-Gm-Gg: AZFdTZf6vnLQu3TnztgX285o8oLQfC94abATNSMbBD2FdbHthBvzPM0ibKsAypni92P
	cwl8mrazqwSwPvBItUKNVQowXu29Q7owOw4KYe+FwBwHd5tgpzKi8yyBzW9n9nFE/3uEsbaYono
	Ovw4COil9s8R568ysvRzLp1CIMvxvH6EsiaAd+h/jXeS/33kLafohgwKzZgLZO6lHwcp959t2F3
	rt4zgceM/jgQ9bjlwWS33HlRsoY95iICwjDvcTwtO3j9Iu6DfFftIoAbI5dxdvVHE5JgzItg62s
	UHzG7nCsPRx4dalFLUg8LgnK27LnZ8EtNFEz93/7OUjEH2EmCPeMAV+JuX7gGHa4erkmx8OAt1A
	PCA6eMeFKOepPfv4SaxOaEof31m+MqTBB5s3z40CscKLkUw/OWBr2Kqdgd5/CJ07qk/VEEUOCoA
	8eN/zMKxvLkDLwgxtlwiTwdAI3aE1SuQGydtC+d1MciXcs0WnChBU0ZIxNyyEf0tDyU/nhKFdOr
	sBDa8Z6fLy1RylMIoA/YElz/k4uOtP2Un+VH9yn8wYfThrAyg0LtAfmyAvGhpvw/W91D/06C6BE
	1+jqQ2WyqU2h7RJS5+W5y5b5iCnXQXMdWLTo9cepGddy/0hgm0Eh4cJAGVpMG0sfzGYeOPsXkht
	SMYue9A==
X-Received: by 2002:a05:6122:431a:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f01ce940e4mr5999029e0c.6.1796536992689;
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm538412e0c.16.2026.12.05.22.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	"Alastair D'Silva" <alastair@d-silva.org>
Subject: Re: [PATCH v7 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Sun,  6 Dec 2026 01:03:09 -0500
Message-ID: <20261205-a733-dt-v7-11-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-5@gmail.com> <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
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

> > +                       dcdc7 {
> > +                               /* Voltage set by DRAM init routine */
> > +                               regulator-name = "vcc-dram";
> > +                               regulator-min-microvolt = <1050000>;
> > +                               regulator-max-microvolt = <1100000>;
>
> This is vcc-dram on the SoC side and VDD2H on the LPDDR5 DRAM side.
> There's no given range for the SoC side, but for VDD2H it is 1.01 ~ 1.12V,
> and nominally at 1.05V.
>
> At least we should align the max with the other boards at 1.12V? Not sure
> why the bootloader is pushing it so hard though. If nothing else comes up
> I can fix it while applying.

Yes, please. 1.12 V matches the A7S, which uses 1.05-1.12 V for the
same VDD2H rail.

Enzo
