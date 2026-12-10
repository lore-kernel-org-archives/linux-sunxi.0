Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932125;
	b=44OuU2KxUcFJs4tXfBNZ//XYc/SXaHmfRUcXfPz8/2h9Ro4SuJIZe2/fYyAJA7D+Mc9l
	 t8970LXL8FnSvwRxrxpcUYYD6sLLR6kRIqOVsLEPrl834R664jDpjf0jWpW6lQMo7buUN
	 FjtTC4HSKi4XMeXNdTWe6z62wyTwphrVaXXw1xlsLT/8kIjzdiflZEWpK0KWpMeOelVPZ
	 bzbRlWfpELco1uQRVOyG1WqaUm68ANKXb3XFFAFSAg1we1ono0wXpMxa+LSg/i8Owxz7A
	 tIt3mpVxnF8ipaflJn9tTQ0FTl66R3ga/spAq3kgcj5ki335M1e9ioKKFqmycP1D0KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=iP2bHNjdLcZXjTuLFtdklPJ+dpoqlR/27Gb/k964GrI=;
	b=3TUJoqpjxpaJnegi46E7f9AnX3s9An5BjDDo2BtZ02r4VZHF4cTHZbjmA4tonCcCtfQV
	 cgYM7SbfAz4MGVjEDQPMVzn2OEkYlNy6HGxaqjYFfLLFboXg5m3YDaF5+UcdawHdWZYXC
	 Dy6+wbBpHVltQe+SBTM/SzY9MPuz1/ZEcBb7FnXgS7t7Yu2XeoMSmUcJEDHrpae+NhTvk
	 kG6yXt2yf3X1bgpjLYWpA0hHp1cRUbt+Ny4Xorj0bIgYO618o6z1IYak/xA1J8L03QH76
	 y+ziASMuYQrqtCyKk/XMzqrb/FwmDGqtj4Hu3jmDoEOy+blJcwUljp2nHkQ5EjYIVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVBsDbbw;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E732606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 19:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E732606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVBsDbbw
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so98983f8f.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932123; x=1797536923; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iP2bHNjdLcZXjTuLFtdklPJ+dpoqlR/27Gb/k964GrI=;
        b=pVBsDbbwuTXnIr9k53VKvBI9+4N5pUSUt4arFoPTVPt7Y/BFhrBHztjcYoZZRVcbkr
         OHiE6qFs5TefMwTzrYOYxkiC4HFzJzIgw2ueAsylRQuTHaix3hDYupa+QMGCUR1RV6cM
         7lFxA5gtdFJ8NVyHY040iNE9O/yfibUrY2yxbiZ2EWH5/NlnQGnpcmR5tC9WDN+3ic16
         BbrxlXL075ezRDbN2un2enPky1MtD3H6Tj1R1JTM2WD7Dz4lFWga/zX0i4kcofo1m7wm
         p3O0mAAh7kAc7jTS0y3uKRRlhAQ4VhIGLUl5KdotTf9lofxB33PUm7C+6wz0f32HVv3S
         csGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932123; x=1797536923;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iP2bHNjdLcZXjTuLFtdklPJ+dpoqlR/27Gb/k964GrI=;
        b=vMrhLbCTT+DSyttb+w7ULUTRA4YNwbCCoBYY0irTCJzXeQMaR2sm6oyBEOBAMlIITH
         4tKMU0/Vqys7BWxfEcy7MiaumaqrUPXGnlxc59z04N2npJZfgFTBcgCyjUY7TiHvL38a
         qwkWRI0voqebvQ3p83pszNYEm8PqDSA5JztD/7GDv4KqNW8VcWl8aMAEjKIfZmhxLK7L
         /NXG5SoFB530PwsxpZVTdtfPerpftnnq8hR6EWSWLmFEEJXpoIroccEB8hZQLcaW5dfp
         DpGLfEhR+qRr9Gl2ILp1yW1h8F9gOHZOy8TzHW1GRpdk9NEGo1cUpodvlAu2SV8HpCW+
         r3tw==
X-Forwarded-Encrypted: i=1; AL+hErGHXZrzWzhu1gJ44l9DAtHKgL/j6iLsLxjY0LPYlSfAJRWIDYreFMENEdcqWSm8S1UJoTDHAOsbf3tlGw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2wy643ukpFcGVt+ttu0noyShhIH4KJaky5XJmYFFL+Tcvx1Mo
	lAXMU0WNR+WNYB5f3CmroknULYvgupeaEd+3sTyMriSZe0TCGQtLbNz7
X-Gm-Gg: AZFdTZcfzpFxiixxwka6F4Yzqgn13ZKnxCifa6+3ye45sAl2XF4lYQZaPt8GYpxGltR
	vQNO3EGBD7JvwQhyoOyGewrThyO5t2gfU9+LVWf9foKvMLO1BcTkSSKDwkviAtfnsyCUu+QLyN2
	9xbhSV9YSKaoFRf+0TPayQVzR66UyRjZVs8hBJgsi5eFqgFrolq8pkqD2CiT8EPYxNUBz8hk63t
	xYvXlwDeujCj23d7K98br3C16jT/SWuBHCkaj0GOYifzfDlHrD/nhRPrhohYEMHqm1BnVDHV8fm
	SqhNGEzoFqYZJs61n19hADhJEXigrOOJtqOHknuDUaIWtM6tf33IOI3buqb7wzvcaN78mY2RU1Q
	SHwLbx0bZm5aM2J12246JwKXtiifA4x+pxX2IQUTingtLnACyGXezthhUvviEjjSgnQjY3BZd3S
	73o7Qy/08LJId1kHu3+MavczPMOEXdwvKBJsBf2W7n1TZStss0YmOOlR+XlykrMUBl2FxdVjA5b
	+qdxY6n71CFPMiQZlvTYBZhVOV0E6zFBP0nnsRj4efFE0JjcOBLNxdk/i2y6z2pCu6p/+2WlfMZ
	7INrLWxlw3BQqe2Fn1j2V3xYksQKXNw8TPXm5dgxTBXuVwYToE+WmfZDSFRiwdzFRilfX5xMUZ7
	W/8K7Qbs4nBO2onErLXuzEIUD76MWC9MBZrkycIvHpjxGbjd/1Q+s5p/ldGRk4UqvlDEhJqb+pp
	CobTFdiyNKXAcCqMv01C58iAnuLJqcsrlmbp6wTu8pqyUHv83F63wtLneNhkXmvJ5bYROL9QAzj
	ko/pUdaLy0htZI1wkiT6wp2xkK4EEesJZZfAdQByfCuFZRD/Qgp7PNK6O5YxUNDQg==
X-Received: by 2002:a05:6000:2212:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4e33dc028bbmr444997f8f.45.1796932123307;
        Thu, 10 Dec 2026 11:48:43 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm375172f8f.53.2026.12.10.11.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:48:42 -0800 (PST)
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
 Re: [PATCH v2 14/17] riscv: dts: allwinner: add the Allwinner V861 SoC
Date: Thu, 10 Dec 2026 20:48:40 +0100
Message-ID: <go_MdTLvQB2J29lX9w1LtA@gmail.com>
In-Reply-To: <20261208-v861-v2-14-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-14-5f227d05c20a@iscas.ac.cn>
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

Dne ponedeljek, 7. december 2026 ob 17:09:53 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Add the V861 SoC with its two C907 harts, PLIC, ACLINT devices, clock
> controllers, RTC, pin controllers and UART0.
>=20
> The cache geometry, PMU events and ISA extensions come from the V861 and
> C907 manuals. The C907 is RVA22 compatible.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi | 295 ++++++++++++++++++=
++++++
>  1 file changed, 295 insertions(+)
>=20
> diff --git a/arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi b/arch/riscv=
/boot/dts/allwinner/sun252i-v861.dtsi
> new file mode 100644
> index 000000000000..673ce77c62ad
> --- /dev/null
> +++ b/arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi
> @@ -0,0 +1,295 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/* Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn> */
> +
> +#include <dt-bindings/clock/sun252i-v861-ccu.h>
> +#include <dt-bindings/clock/sun252i-v861-r-ccu.h>
> +#include <dt-bindings/clock/sun6i-rtc.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/reset/sun252i-v861-ccu.h>
> +#include <dt-bindings/reset/sun252i-v861-r-ccu.h>
> +
> +/ {
> +	#address-cells =3D <2>;
> +	#size-cells =3D <2>;
> +
> +	cpus {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		timebase-frequency =3D <24000000>;
> +
> +		cpu0: cpu@0 {
> +			compatible =3D "csky,c907", "riscv";
> +			device_type =3D "cpu";
> +			reg =3D <0>;
> +			d-cache-block-size =3D <64>;
> +			d-cache-sets =3D <64>;
> +			d-cache-size =3D <16384>;
> +			i-cache-block-size =3D <64>;
> +			i-cache-sets =3D <64>;
> +			i-cache-size =3D <16384>;
> +			mmu-type =3D "riscv,sv39";
> +			next-level-cache =3D <&l2_cache>;
> +			riscv,isa-base =3D "rv64i";
> +			riscv,isa-extensions =3D "i", "m", "a", "f", "d", "c", "b", "v",
> +				"zic64b", "zicbom", "zicbop", "zicboz",
> +				"ziccamoa", "ziccif", "ziccrse",
> +				"zicntr", "zicond", "zicsr", "zifencei",
> +				"zihintntl", "zihintpause", "zihpm", "za64rs",
> +				"zawrs", "zfa", "zfbfmin", "zfh", "zca", "zcb",
> +				"zcd", "zba", "zbb", "zbc", "zbkc", "zbs",
> +				"zkt", "zvfbfmin", "zvfbfwma", "zvfh",
> +				"sscofpmf", "sstc", "svade", "svinval",
> +				"svnapot", "svpbmt";
> +			riscv,cbom-block-size =3D <64>;
> +			riscv,cbop-block-size =3D <64>;
> +			riscv,cboz-block-size =3D <64>;
> +
> +			cpu0_intc: interrupt-controller {
> +				compatible =3D "riscv,cpu-intc";
> +				interrupt-controller;
> +				#interrupt-cells =3D <1>;
> +			};
> +		};
> +
> +		cpu1: cpu@1 {
> +			compatible =3D "csky,c907", "riscv";
> +			device_type =3D "cpu";
> +			reg =3D <1>;
> +			d-cache-block-size =3D <64>;
> +			d-cache-sets =3D <64>;
> +			d-cache-size =3D <16384>;
> +			i-cache-block-size =3D <64>;
> +			i-cache-sets =3D <64>;
> +			i-cache-size =3D <16384>;
> +			mmu-type =3D "riscv,sv39";
> +			next-level-cache =3D <&l2_cache>;
> +			riscv,isa-base =3D "rv64i";
> +			riscv,isa-extensions =3D "i", "m", "a", "f", "d", "c", "b", "v",
> +				"zic64b", "zicbom", "zicbop", "zicboz",
> +				"ziccamoa", "ziccif", "ziccrse",
> +				"zicntr", "zicond", "zicsr", "zifencei",
> +				"zihintntl", "zihintpause", "zihpm", "za64rs",
> +				"zawrs", "zfa", "zfbfmin", "zfh", "zca", "zcb",
> +				"zcd", "zba", "zbb", "zbc", "zbkc", "zbs",
> +				"zkt", "zvfbfmin", "zvfbfwma", "zvfh",
> +				"sscofpmf", "sstc", "svade", "svinval",
> +				"svnapot", "svpbmt";
> +			riscv,cbom-block-size =3D <64>;
> +			riscv,cbop-block-size =3D <64>;
> +			riscv,cboz-block-size =3D <64>;
> +
> +			cpu1_intc: interrupt-controller {
> +				compatible =3D "riscv,cpu-intc";
> +				interrupt-controller;
> +				#interrupt-cells =3D <1>;
> +			};
> +		};
> +
> +		l2_cache: l2-cache {
> +			compatible =3D "cache";
> +			cache-block-size =3D <64>;
> +			cache-level =3D <2>;
> +			cache-sets =3D <128>;
> +			cache-size =3D <131072>;
> +			cache-unified;
> +		};
> +	};
> +
> +	osc24M: osc24M-clk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +		clock-output-names =3D "osc24M";
> +	};
> +
> +	pmu {
> +		compatible =3D "riscv,pmu";
> +		riscv,event-to-mhpmcounters =3D
> +			<0x00003 0x00006 0x0007fff8>,
> +			<0x00008 0x00009 0x0007fff8>,
> +			<0x10000 0x10003 0x0007fff8>,
> +			<0x10008 0x10009 0x0007fff8>,
> +			<0x10019 0x10019 0x0007fff8>,
> +			<0x1001b 0x1001b 0x0007fff8>,
> +			<0x10021 0x10021 0x0007fff8>,
> +			<0x10028 0x10029 0x0007fff8>;
> +		riscv,event-to-mhpmevent =3D
> +			<0x00003 0x00000000 0x000000a5>,
> +			<0x00004 0x00000000 0x000000a6>,
> +			<0x00005 0x00000000 0x00000036>,
> +			<0x00006 0x00000000 0x00000038>,
> +			<0x00008 0x00000000 0x00000027>,
> +			<0x00009 0x00000000 0x00000028>,
> +			<0x10000 0x00000000 0x0000000c>,
> +			<0x10001 0x00000000 0x0000000d>,
> +			<0x10002 0x00000000 0x0000000e>,
> +			<0x10003 0x00000000 0x0000000f>,
> +			<0x10008 0x00000000 0x00000001>,
> +			<0x10009 0x00000000 0x00000002>,
> +			<0x10019 0x00000000 0x000000a4>,
> +			<0x1001b 0x00000000 0x000000a3>,
> +			<0x10021 0x00000000 0x00000003>,
> +			<0x10028 0x00000000 0x00000036>,
> +			<0x10029 0x00000000 0x00000038>;
> +		riscv,raw-event-to-mhpmcounters =3D
> +			<0x00000000 0x00000001 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000002 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000003 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000005 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000006 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000007 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000008 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000009 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000b 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000c 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000d 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000e 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000000f 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000016 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001b 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001c 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001d 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000001f 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000020 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000021 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000023 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000025 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000027 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000028 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000029 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000002a 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000030 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000036 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x00000038 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000009b 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000009c 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x0000009e 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a3 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a4 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a5 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a6 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a7 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a8 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000a9 0xffffffff 0xffffffff 0x0007fff8>,
> +			<0x00000000 0x000000aa 0xffffffff 0xffffffff 0x0007fff8>;
> +	};
> +
> +	soc {
> +		compatible =3D "simple-bus";
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		interrupt-parent =3D <&plic>;
> +		ranges;
> +		dma-noncoherent;
> +
> +		pio: pinctrl@2000000 {
> +			compatible =3D "allwinner,sun252i-v861-pinctrl";
> +			reg =3D <0 0x02000000 0 0x400>;
> +			interrupts =3D <67 IRQ_TYPE_LEVEL_HIGH>, <71 IRQ_TYPE_LEVEL_HIGH>,
> +				     <73 IRQ_TYPE_LEVEL_HIGH>, <75 IRQ_TYPE_LEVEL_HIGH>,
> +				     <77 IRQ_TYPE_LEVEL_HIGH>, <79 IRQ_TYPE_LEVEL_HIGH>,
> +				     <81 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&ccu CLK_APB0>, <&osc24M>, <&rtc CLK_OSC32K>;
> +			clock-names =3D "apb", "hosc", "losc";
> +			gpio-controller;
> +			#gpio-cells =3D <3>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <3>;
> +
> +			uart0_ph_pins: uart0-ph-pins {
> +				pins =3D "PH9", "PH10";
> +				function =3D "uart0";
> +				allwinner,pinmux =3D <5>;
> +				bias-pull-up;
> +			};
> +		};
> +
> +		r_pio: pinctrl@2000540 {
> +			compatible =3D "allwinner,sun252i-v861-r-pinctrl";
> +			reg =3D <0 0x02000540 0 0x60>;
> +			interrupts =3D <85 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&ccu CLK_APB0>, <&osc24M>, <&rtc CLK_OSC32K>;

shouldn't be apb clock <&r_ccu CLK_R_APB0>?

Best regards,
Jernej

> +			clock-names =3D "apb", "hosc", "losc";
> +			gpio-controller;
> +			#gpio-cells =3D <3>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <3>;
> +		};
> +
> +		ccu: clock-controller@2001000 {
> +			compatible =3D "allwinner,sun252i-v861-ccu";
> +			reg =3D <0 0x02001000 0 0x1000>;
> +			clocks =3D <&osc24M>, <&rtc CLK_OSC32K>, <&rtc CLK_IOSC>;
> +			clock-names =3D "hosc", "losc", "iosc";
> +			#clock-cells =3D <1>;
> +			#reset-cells =3D <1>;
> +		};
> +
> +		uart0: serial@2500000 {
> +			compatible =3D "snps,dw-apb-uart";
> +			reg =3D <0 0x02500000 0 0x400>;
> +			interrupts =3D <2 IRQ_TYPE_LEVEL_HIGH>;
> +			reg-shift =3D <2>;
> +			reg-io-width =3D <4>;
> +			clocks =3D <&ccu CLK_BUS_UART0>;
> +			resets =3D <&ccu RST_BUS_UART0>;
> +			status =3D "disabled";
> +		};
> +
> +		r_ccu: clock-controller@7010000 {
> +			compatible =3D "allwinner,sun252i-v861-r-ccu";
> +			reg =3D <0 0x07010000 0 0x400>;
> +			clocks =3D <&osc24M>, <&rtc CLK_OSC32K>, <&rtc CLK_IOSC>,
> +				 <&ccu CLK_PLL_PERIPH0_200M>;
> +			clock-names =3D "hosc", "losc", "iosc", "pll-periph";
> +			#clock-cells =3D <1>;
> +			#reset-cells =3D <1>;
> +		};
> +
> +		rtc: rtc@7090000 {
> +			compatible =3D "allwinner,sun252i-v861-rtc",
> +				     "allwinner,sun50i-r329-rtc";
> +			reg =3D <0 0x07090000 0 0x400>;
> +			interrupts =3D <138 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&r_ccu CLK_BUS_R_RTC>, <&osc24M>,
> +				 <&r_ccu CLK_R_AHB>;
> +			clock-names =3D "bus", "hosc", "ahb";
> +			#clock-cells =3D <1>;
> +		};
> +
> +		plic: interrupt-controller@30000000 {
> +			compatible =3D "allwinner,sun252i-v861-plic", "thead,c900-plic";
> +			reg =3D <0 0x30000000 0 0x4000000>;
> +			interrupts-extended =3D <&cpu0_intc 11>, <&cpu0_intc 9>,
> +					      <&cpu1_intc 11>, <&cpu1_intc 9>;
> +			riscv,ndev =3D <150>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <2>;
> +			#address-cells =3D <0>;
> +		};
> +
> +		aclint_mswi: interrupt-controller@34000000 {
> +			compatible =3D "allwinner,sun252i-v861-aclint-mswi",
> +				     "thead,c900-aclint-mswi";
> +			reg =3D <0 0x34000000 0 0x4000>;
> +			interrupts-extended =3D <&cpu0_intc 3>, <&cpu1_intc 3>;
> +		};
> +
> +		aclint_mtimer: timer@34004000 {
> +			compatible =3D "allwinner,sun252i-v861-aclint-mtimer",
> +				     "thead,c900-aclint-mtimer";
> +			reg =3D <0 0x34004000 0 0x8000>;
> +			reg-names =3D "mtimecmp";
> +			interrupts-extended =3D <&cpu0_intc 7>, <&cpu1_intc 7>;
> +		};
> +
> +		aclint_sswi: interrupt-controller@3400c000 {
> +			compatible =3D "allwinner,sun252i-v861-aclint-sswi",
> +				     "thead,c900-aclint-sswi";
> +			reg =3D <0 0x3400c000 0 0x1000>;
> +			#interrupt-cells =3D <0>;
> +			interrupt-controller;
> +			interrupts-extended =3D <&cpu0_intc 1>, <&cpu1_intc 1>;
> +		};
> +	};
> +};
>=20
>=20




