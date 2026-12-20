Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777220;
	b=ssJYRV5FPL1Uw93hwfGBhdDnKWLrDC2k7CRMVT0WZmn3LAr0Qhbj/a+xnXTAfjM4uX58
	 z2tno6AAZKxsIlt657k7o8y/yuBtqd6EWbq5UPDt2umd932uD7M0+PrNiCR92riaNebtN
	 +MRIGLmG0K1K/hr9RBvvliZaprLz+0mn81jAMiKEs6og8niSGUJk2glko2n2HUmPE182U
	 QuptXJqfw9kuWl6lUdQJ6BK/tg1r+ZSqZacXVZdZgMclwLwTfUahH6HK1QzS0MrSYE7Bz
	 2jp5luJGRvpVkzvtrMEzHYYXohtuTxNhMsRKsUi33iSpnM+dQWa8Pht2QLkpWa3kOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
	b=CO9yrZnBZV1oHJPG6EOnrj0+ryMMqsNWlfnr85vQ2Rs8I0oe5qMzyK1cvemQ8OtEOVd4
	 wT2CNVsTLpEj9IO+UaBx8NHnz7RuVD1KPz2k0s0AXWDBpB3xBLAKtKxhmeOdlVyvhQZjs
	 KPtYImZu34W9N3T2kpfbnmJO+AYaxiqVsaF9BnXm2KTpL6c/jmCOZV4BA6gbdryVpK4gK
	 2yMAxk+UQN392Y/pb72PnQhqW+8wfNH6NnEm1walhEoTT3T5oCS4KJZWNS5+y2KkhWM5a
	 R+ptLU84fM7Y/ZFAGJNmQr/z7NPDDZxK7hLBRF6ssYy9H0sF2TOFbpNd/TtH0xml1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AC4BSAwf;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC292606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 14:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC292606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AC4BSAwf
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso184310f8f.0
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 06:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777217; x=1798382017; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=AC4BSAwfEdVASZu2rMu2V08g5e8SlgnNzXR2ITcIRKM25njqT2GRltWSRNZfjnAVkx
         34cOaZVMUEYtrlPHdG8foUIIendXJuFZYAeyptmEL+Dacgc6nypsUcSRkhkdwPsHK/xD
         Jzo38CL0dta++yFzUb9NgNpJ9fVast/8FXg9ipGbUdB0L6W9o2nrJAs3C0VBE5vF7zSp
         5ITEhe9aPGInFg7bNSlgN8ToU23xJaA0wM0hvSZANelbo4jruUrq04/Hr+qv5TFdPgEa
         BI08j4y+aPtKhvUPGLJ6OVPdL0guHW5ZhNDUnlv/phu4akyYOD38PKKSozL9XC1RyExO
         68AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777217; x=1798382017;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=0hh+mBCkpblbCZHBREOQKYxl/gdanH6iv3Eb43yRX2gXIdfr/IIe5fHmwLtLD/8Wz5
         ZXl36Qft0EF5gJrjMaRx9gxtY4pcJ/mdHJk5/rf654kltsLvoyDcNtebc90p2BfExpBT
         Mdpx4OxbG1VqknaMSAux7Jb00F4T4LucL6x0pfujUv9cw4f/8ou4iGQ5BIByw0FlmF4m
         NrzT3KbCr8qP3Fyhxh/1lspuAzm5MA/4OzK4BWYkNocogmjZ/AY/ZVWyIK/nlpPKXE08
         vBoTMUSuIiBq+T1BmURzF2jeZGeD5kSo6FRlqQ6gPG+A/1aNbglLEYKkLtYL3wt6tTK9
         NnZQ==
X-Forwarded-Encrypted: i=1; AL+hErH+ZddfTsoIGRkclbJMi+SZmHN1+QlepOqBqomDGPHwdWRui8wsa4O1di+Q3vl6SVZdI7PXTYJWphwTMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGXEfobmd6p+4WrsJ5rLMXaNfJC4gm0R85JdcJE+Z8XOhD0LFsD
	bADqxFju12CmKxOZIk16BJPGq4Mp6opdF5lhT0dqAhUpQ+sqoV/VqkgxkOHZK+AqZVg=
X-Gm-Gg: AZFdTZfZUtVGNUm8zLh9Z1R5RgxYNkdtMQzAIQagrnkra4otfhTO4aIENVcfja03oUH
	gGwsvuyFcoECp12kTqTEHfC8MbeS54/xM8v3jfo5XodyWeB4gRimWKSUv0Rune6AoTRoxaaRWBd
	nPg2rCN4LKaLMOPhBsG/moAX3P+JuLFFW5ZBqYhNWzmIO86ArGHrzrHboioDt/4CwI/wgma7CBu
	wALMhqjDPqn6/WVRZT64Is2ojPTEHCaxc95uihJzFBxKYAKW8lgIiG5GgKcwQAC00IfB2SOi+iR
	9pxQOLdGiLeemF2DSGpGGJB84/rpz2I+Wjs5wmEThGZW3m6jpd45cTFKsVTW54f7Npza6B3WlDw
	D9oioSwkjFeBVEmgVaZAyo3nJg8N4M2fQ+KFHaLVo6G3J3OlhTwZmNcqWVcE9xw2fd90QspGfKM
	pQffehXu95Q1FXe6fpj8O7tD2y6KuIF5cm6GB9Cj4RBZ1n3mPxis0TYjs+qOIdmXdIIp8qXS96w
	taL2BsRAGiyL18U29ugH/d7CYSi/+wsRpdo+5SFHmusL+VEO/IDZg4+VKKb7NauQHNsuLtjEkOS
	SO2sYqmKzd+d6oRtEFEcbBlSD684qmNXArHdpQum9H5T+gGRISelKc6qeMmE/HLHz7HniQ==
X-Received: by 2002:a05:6000:4a0a:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4eee122b3c0mr7793628f8f.4.1797777217034;
        Sun, 20 Dec 2026 06:33:37 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm9683023f8f.20.2026.12.20.06.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:33:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
In-Reply-To: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
 <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
Date: Sun, 20 Dec 2026 15:33:35 +0100
Message-ID: <1jtsk82f9c.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sun 20 Dec 2026 at 18:15, Chen-Yu Tsai <wens@kernel.org> wrote:

>
> This property comes after the common ones, so after drive-strength.
>
>> +                               drive-strength = <20>;
>
> Maybe the drive strength should be left to the board to set? Let me know
> what you think.

I'm not sure either. The drive strengh (and tolerable overshoot that
goes with it) depend on the function and the actual HW. I think it
makes sense to have a sane default. If another board needs somthing
different, it can be overriden.

I admit I've just picked the vendor value and checked that it worked.

>
>> +                       };
>> +
>> +                       /omit-if-no-ref/
>> +                       spi0_cs0_pins: spi0-cs0-pins {
>> +                               pins = "PC3";
>> +                               function = "spi0";
>> +                               allwinner,pinmux = <5>;
>> +                               drive-strength = <20>;
>> +                       };
>> +
>>                         uart0_pb_pins: uart0-pb-pins {
>>                                 pins = "PB9", "PB10";
>>                                 function = "uart0";
>> @@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
>>                         status = "disabled";
>>                 };
>>
>> +               spi0: spi@2540000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02540000 0x1000>;
>> +                       interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 23>, <&dma 23>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI0>;
>> +                       status = "disabled";
>
> "status" is always the last property within the same node. (I know it's a
> bit weird since technically the two *-cells properties apply to child nodes.)
>
>
> The ordering issues are fixed when applying.
>

Thanks a lot for this. I'll pay attention to this next time.

>
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi1: spi@2541000 {
>> +                       compatible = "allwinner,sun60i-a733-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02541000 0x1000>;
>> +                       interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 24>, <&dma 24>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI1>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi2: spi@2542000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02542000 0x1000>;
>> +                       interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 25>, <&dma 25>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI2>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi3: spi@2543000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02543000 0x1000>;
>> +                       interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 26>, <&dma 26>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI3>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>>                 gic: interrupt-controller@3400000 {
>>                         compatible = "arm,gic-v3";
>>                         reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
>> @@ -736,5 +813,20 @@ rtc: rtc@7090000 {
>>                         clock-names = "bus", "hosc", "ahb";
>>                         #clock-cells = <1>;
>>                 };
>> +
>> +               r_spi: spi@7092000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x07092000 0x1000>;
>> +                       interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 53>, <&dma 53>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&r_ccu RST_BUS_R_SPI>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>>         };
>>  };
>>
>> --
>> 2.53.0
>>

-- 
Jerome
