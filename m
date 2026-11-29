Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795924995;
	b=Ljdr8Kg1g9RXzZ6VKMlQX1X+88O2akDZHf8Ap7g7f93aC4toe+vNTy9qGET8zAov5uHX
	 Fz8Ebwju23u4uGsfZgcmRWxRlx06awdX+oono7eqsRLGPx6wD2nbsMZaFOjOD7mADuWQe
	 w2eM/oroN/QvpSLwBDAGdWGmys3pnLNi2JMnAb0glHK1zljKjQ06Z68hmLr5V//PiKkeP
	 l2zlHzfq5AVPEuRAE8j9wJk36uDsoHf+tcIrT0GVFyx0QA62UzOtVPYSi/rnYXHMKIfmc
	 mghYr1BBx2a8+wyh4ziup/XtnGkULYxJGk+mge255nMth1HLFHoCAHMv3ApV6JG4Rfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
	b=mCKbwiWr+UXogDMw0sLRSmlKWre8FNCv7oSX3FgPM0ajJX6rLmr+Mt6jkYG0bI8PMuUO
	 hQCOoy2M0K0Q0ZcgXAiZszi5dN60w1lp+VLJroYDfVFU9IQme6VbsWjzlrf7tTPrwVKSm
	 ptqgCUjBBIgvx/LvXNYJUV8U48U/jDFesGNeWT1i4ZvMyZtmXsA9tAMnzEFfiPl46zUat
	 uLxvJ+cTANhfScn6FVB5odN8fqTfNMmoVxhs77mA9kETuLP2Hz8aqx/Ma6i2ucuqdhlte
	 Girejct3UO57HMexZUFCc9hY9+zKHOZ/l9k9sS7ES7bt+A0YeYkLhsCbYtVlGo3bT5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcdAR3oE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B2A606A324
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 04:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B2A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcdAR3oE
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b335eeb340so80277157b3.0
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 20:03:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924994; cv=none;
        d=google.com; s=arc-20260327;
        b=KseYcUAd+qLJeCl3IMEMYhB5YM4YF4bWfwijbxXb6tDz4avUCEq0HtykSMnpqARqyl
         3B7qB6ww6gN1zLZtOKEeJkyPz/4zyeABM+GgQ6uGT49cRv3M0Zi+I5gFtFOOoxFir9GT
         9TzX24T87hgpL6zUKYuVRNdifbXWS/lkxRaoGSRteMlr47gZC5aupSaleJAZ9xh3gmpN
         sMCjbb8p9cH1ub2co+Qx2DGaSHyMWXV+uNzUJzcNUkKP/Wbfu/AU0oWUOsXfgDvervpy
         wxBHcdQ74eaIBNm10hq2SmAUmI075VFMKju28bRyt5yeO9Kn++nQ3c6QyhexhXRu+xhT
         eQ8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        fh=xvgxA0BviuyQ/PNu5/1QM13GNzPkqvxYPxPcTxv0sO8=;
        b=EVhAqOa2cskCgu5gAc8P5aXJ7HRA0YLmGrPaEolNbQBNkxkErpGTCxZ/KIOlFbWj0P
         zgLfkiWx9Y+LqJqnFT5vFPZJjj6nhfGwWIRuMISHb/WRz/EtqCkKG9JWf4yFmehj+wB5
         GvpbxTpjAGlGPul6TBE1+Ox4HJTXScqpmMrHBsjhJGdAmhtpzeps/HTEe+MGqcBSttmH
         w2B3uYnGottmPUDUkM7PZ/I1YLbLUSnQwhsKWFwkc+LIjeK+RBkG4Hzl1eclXZy8Y4ap
         E7w/+q3WSS/zLRmKdiAvIsa2cAabjb+J9zXJeuUm+3CNDsCg461yjiVJ3/clTpXPYuNc
         vwQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924994; x=1796529794; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=IcdAR3oEs19KkddtWha3FK646eh3Y4ketUX3idufewM53K57cPPIbFjBa2Vc8PWW3H
         uZ4yda25+nDQuC/mwjyu9ydXLkS/WUab1S0MtSdwSsFNwBffVzCpX32QBFhzbILJ0f3C
         Y8FSHM7xhIpJYu1TdQLQuw+xbXXAzBq4/43H7WlsBCNWaj0WAUeAHjzt7T619hld1ekJ
         pE1fN8rXirD4VnNmSvjJW/yT/mTExBKLt7FJeZVhY+Rm5xZKW0JrL6N4YWDv1axL8xd9
         EAyutTBj9tE79vL+efGvDRJ33fV7wcpIQ1Zfuiy7yww1PljbStpRbumhC9NrA2Q/Z7yu
         Hl4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924994; x=1796529794;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=nSHOz1uWnCOnzBqLz3coWglqYvFBBztvWZZ3TWbQAAd04iL8eTnhSLWyzcMhYq/njw
         vGoK8ouYGEzVQvtL9Qk2cj6XQGjiWVpYdozLrAjwZ7wM8+bRPKLoanIMwiOSmquqJTTn
         6GrBsYFKdc9E4xd7a8Fmbpn8zr/r/azlXHjSEIf4NDa/2qYInKY1gARPCDrYi0vJYvKn
         KEmVP88QP+GYyzyCaeNUcVm/mXio7JMscLoqXOOzULB3gKslRjRIJN0KM1BbD6yPGuVL
         01Mlf7bwqhcz4UCaZhgornjPgKvX1dMvxch/Qfbt4VNBg55mg5Zto783YtsXEKg7hgjA
         sCJg==
X-Forwarded-Encrypted: i=1; AL+hErEizhrqP6vgCzC6InwkYfdHouq3dQy3fTAPHSjOpXABQWTj7V6Lm3LFr5Bj/UqvKXDmuBoUHLp0K5bVTQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+YhRpoPd+1U3W7HxSqy/XvLzwuA6TtFbtJJKxDuVWU/I5yFcET
	fLH+ih7RLUV+NrsIw9TNaX2m23ZZ/0dwvexYZNOitrxz0WBw+D7WtUihKmzIvAlfeagCn3AgjjL
	tbKHpwv9hxK4NbYj1Cev/AbbnEOrpkg==
X-Gm-Gg: AZFdTZfapR8EfKsJySb1EzyEKbsu4TZ4idb2m6j0Ik6gJl2bmWlugCrB1PDW1RXLULz
	82YVi4d0+xikc84bEjDjLfCIytwe5arJyWa95E277nFt5ZYFErRwHSlAJIVO9nCPMHc5PUWPIdb
	mz3ZU2KyTVQU4ic9l8+wqOSY1MUhJKdPId27BFpxz6p37cS22e1emNvo9ISy+1YXqw40vzm56QN
	aYALfufjoVkwRozuchDt+DKxjKWYMylgIjfHO2inIc8e/qkSoAbE1prM9PQlqjiIbF7Jxatab3V
	dwQnha2tYP5GtIpCVJwSZVsFhwggSeAX8MJlyb/kbMCaY1rVJsANxBmLduVSSDqcxjJVt5n/fWu
	y/+GysY22zHV3qTsYRV1Rg4l1CCZOyxPAClGdRPGrk/K62BfF7hhHC1pasSdw8kfAAQEWjy5Y4N
	hbp4la6hLCtukrs9Q=
X-Received: by 2002:a05:690c:29a:b0:8b3:5b88:a20a with SMTP id
 00721157ae682-8b5204a9987mr108562607b3.61.1795924993762; Sat, 28 Nov 2026
 20:03:13 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120-k5c-dt-v1-v1-0-d9681df67bc0@gmail.com>
 <20261120-k5c-dt-v1-v1-4-d9681df67bc0@gmail.com> <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
In-Reply-To: <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sat, 28 Nov 2026 22:03:02 -0600
X-Gm-Features: Aa3M54pUVWp2uJSrFhJnDH-vFpv1JD6XEgQB4yfyaYTyJSla-XCJ4kgDGrXaJTo
Message-ID: <CANxy8yTMfgoJXdqK+FY4kyZzv4M4y-5Bi4G=iRj9XVfd-ZpGRw@mail.gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"

Hi Andre,

On Thu, Nov 26, 2026 at 01:05:26AM +0000, Andre Przywara wrote:
>> Mainline has no binding for the AXP707. Its chip ID register reads 0x51,
>> which U-Boot's AXP803 code accepts, it works with the AXP803 driver, and
>> the vendor device tree also describes it as an AXP803, so the PMIC node
>> uses the AXP803 compatible.
>
> ... as on every other A133 board, so please drop the lengthy explanation.

Agreed, dropped in v2.

>> Not described yet:
>> - Ethernet: the board has a Maxio MAE0621A PHY, which needs a driver
>>   that is not in mainline yet
>
> Is that so? In the v1.3 schematic that I am looking at, it shows a
> Realtek RTL 8211F, and also the board pictures on the KickPi website
> clearly show a Realtek logo on the chip next to the magnetics and the
> Ethernet socket.
> So what is going on here?

My board's PHY at MDIO address 0 reads ID 0x7b744411;
a Maxio MAE0621A-Q2C. I even checked the V1.3 schematic
shows RTL8211F. I believe on my board the part was substituted;
other boards may have the Realtek.

> And besides, even if you have a Maxio PHY: how is this clocked? Does it
> have an external crystal oscillator? Or is it clocked via some PWM /
> clock fanout pin from the SoC? Only in the latter case you need the PHY
> driver, with a crystal it should work with the generic clause22
> compatible string. Once we get a driver, the code will auto-detect the
> PHY ID and use that driver, for a potentially improved feature set.

The schematic shows a 25 MHz crystal on the PHY's XTAL pins,
and the SoC doesn't clock the PHY (the EMAC-25M gate is off,
and PH13 is used for the RTC's I2C). With "ethernet-phy-ieee802.3-c22"
and the reset on the MDIO bus; auto-detection works.
With the generic PHY driver, the MAC failed to reset
("Failed to reset the dma") on 3 of 3 cold boots.
Debugging showed that after power-on, page 0xd92 register
2 reads 0x210a. Clearing bit 8 alone (0x200a, the value U-Boot's maxio.c
writes as "clock mode: crystal") fixes it, on 3 of 3 cold boots.
So even with a crystal, the generic driver is not enough on this -Q2C:
a driver has to clear this bit.

The updates are out with v2.

https://lore.kernel.org/all/20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com/

Thanks,
Rajan
