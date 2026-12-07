Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679604;
	b=FJTZm0ulP8/Tq5Unk10gZtL2Y4a6AUMSsBelDi+y6FirrmW/81yMBH8cYYKBHQ8noKub
	 weNnO4hfrEZaOHUxV8hLRUtqU20mxSXluEYL1f4omdJOzcYb4BJf2RwNcq+hUqFt8UMGz
	 EFJgBOsANlYqhYkVFhbmwVz7YyQ3hbD7PchOKc7n/bK3e5qa2eH+MM3V/Gz2DXiJHfuov
	 Yw2PgPsBlc0Rl72xf5HVxa1tKukon27isumT2JT7g0A7VFlkr0scWuI4qQpjHZidkppI/
	 HRRuu2nmj8B15c2fXrC6Enc+Uc6P4vgoPXxh5hCsVQeJUwLi7L9rpaM9sBqBot+Z6yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
	b=exLZfwVWSYwkAWaY2mULFQDMNKPdV4O5zpPmjpnIYX8ZWsWOu1vmumxEeLp6vGAVqj/y
	 h3CP106jvQ2QsiT9poHNuHT1xcSovM7IhmrPIxwSDbiUbivnDmFUp3102o8ttoMjcBtL/
	 mkRo1juSCuF2xowaJ6LQRqaqkc9codjN6hEwUsmSAp0qBVRke/AtRBk1HaUiVSKKrKGDX
	 EYWCbsDNjYWMeJdx0bR7h6J74wJFzACW1fmgRV21F+khX3bS4D9+6wJ/xfg9glhFB8op+
	 Rg3lPDtBW7z+Kbiunobxa7c7S8zGuwqSTF/c9bVyGDrN2pr7bL620qHnxmt+nFU0GGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+Th7qHO;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02897606A33C
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 21:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02897606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+Th7qHO
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so6939933eec.1
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 13:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679603; x=1797284403; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=E+Th7qHO0xDtybOe2+fwEe7ip+JD0cr7qy/5wP6mqLlvoZeJozQ7f9LxvZKsPjfFTV
         nyoAZWfwaaARn5tZK0avlvxVBrxYLeiiBl2WI2IJWCEpB30PSZ3owrDAuy8pNho4RSb4
         Z8gf8piItrpuXJt628O4aQyF4m9GvY1IjVcI536Hexj8GmHRBFN4q3Rv7gAh2M+7EgIg
         jxgHrJfuVD06FoRzLSVdZkcXWVeyn6oUa2LPOMBPd3DyX5gFvn936QkUCL4sngkqCNoU
         cIda1J6dM+LafYcvRitv5mCxg/ztoHwAK9Pn0vIWDK+jd++C5ShGru96X/oMP11MazO2
         HKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679603; x=1797284403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=qlGmsk/9dulzpVIJLDD6EbB45UqGyf2TuJkV6btSJ/PKvxlGaGYEqMXaaymIVxrxP7
         lb0pf8z69g0BIUkIveDoGOIaflegQqnE63iNS/BaZOMd7P8ui35kq4iuohnSIdCITZQg
         BzdT5gPyoq1TQjIjE5trWAAFSPMOtyfWpKEaQ+NModjKaWc1hdjNN7mOTz6TEDSFBzDp
         bSeyJyNn8KRAgsuZokzxckTSFluxquXFpWhShvaxS+9j0VkHmrbH+SUW5k1KpjjNSF6X
         kGQtnEnGrC51y+YSh9Y2ijCU97iFdI+g4AtZjF/rSld8gr81/YYhwZeDTl22W8t3C50z
         sSww==
X-Forwarded-Encrypted: i=1; AL+hErE6AF6OcA0n0+sj7y7BnJzXGs/QIlefcw2JQ1un/Ho4LwHJJokNfQN1EfjcdUYM+dIvXQ2yjwTyhf9ZGw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+GN6A2wWIB1lbM4BOh+CZiOqJdM38xILG3PTnPR0+qGjTMFwj
	DZkpNg3AktspMq/WVp1L3TDAkP8+bkfrws/vd/fym/Q7Cws+sZX+0uKx
X-Gm-Gg: AZFdTZe142yX7VltrIG6Ji83tIHjA/AaAUrIK/4G5FpY19moRZ4zpgAJuF58y8i3cXG
	5GiWe7lgLFY9XIMm7mUWo+1Xv3KfB2SYgT/u7jwAuFcwhieFimYMLkZnv6QAPmuqcRDkU1su1zX
	s9R9NtuNF8PhjrpdqIdLZc3qAHnHthVkIE2pRlWi4iZmpcMRmbPUdY5RlM5DIrV2mlOWGSeOPH6
	b6w23ytPucob7sNkBiYCGxMWY6C5b5/hvl6rBBcaHcuLnQ+INyZ7K5fYAbX/jRMzgJQsZYuq6bh
	ySIGdgECAuxZYTFZH45Zs23SKNYBdTJl6akQ9Jwg/79X0t3fIOj58mWF6iWF8PtvwJ2MkXzmSK7
	OfNsYmT6yTZ2R8+ZCS528hSGNNg4YdIAnF02406UzMxQDDyskRhqt1Hk1wy7nrj+67o79P+mUtW
	bkynZvJkYWCzjy34mLu3VY62v2mwzqgfsqq4WLHGgqIo7ijQQZU2E+ZA2DLsuum8rLyEhHJYvFM
	2V8G4OcpHlZTaUAcxV6z3MIGNS5/51tl5fQhuB+WAnbBAUYRaDJSNbmNQBJXMfhJp4Rx4EZL1uF
	FojjqxkC38UvpbQ01zSLpHUmROqPIDzLI8dvcH+06TGYBFcnZLUC+4gtVYtilbVKy22qYMQCk+0
	PSLFk60xDRDbfCv9qapC22fUNQ+4G5a1DFKvvdbdY+pBIJXwn
X-Received: by 2002:a05:7301:907:b0:369:f291:49da with SMTP id 5a478bee46e88-3875219bfc0mr12341689eec.40.1796679603141;
        Mon, 07 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:5d80:1c2b:a0eb:d0c1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm52743596eec.21.2026.12.07.13.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:40:02 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon,  7 Dec 2026 18:39:32 -0300
Message-ID: <20261207213934.315664-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org> <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com> <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org> <20261207203810.GA3287559-robh@kernel.org>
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

Hi Rob,

On Mon, Dec 7, 2026 at 02:38:10PM -0600, Rob Herring wrote:
> No, Vinicius' series should be fixed. We don't want incomplete bindings
> nor patches that don't apply because of dependencies.

Agreed. I have a revised binding that keeps the D1 fallback and
requires CLK_BUS_OTG ("bus") for the A733. It applies on linux-phy
next without the DTSI patches.

> Or maybe this is another case of needing a bus/interconnect driver to
> manage bus clocks?

USB1 doesn't access the PHY0 control registers behind that gate, and
works with the gate disabled on Alastair's OrangePi 4 Pro. PHY0 does
need it for ISCR and PHYCTL, as Alastair measured. On D1 and A523 MUSB
holds the OTG bus clock, while my revised A733 driver enables it for
PHY0 from phy_init to phy_exit. I haven't found a need for a separate
bus driver here.

The binding checks and the driver build pass. I haven't tested the
revised driver on hardware yet.

I'll coordinate the DTSI change with Alastair before reposting.

Thanks,
Vinicius
