Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582753;
	b=0UxECqgYDjQId4r5zzihbBPnjG73d5kiJwlerIL+NboNp1YGmqDcdYjvWlUhMNl4V6HL
	 bUooB2OVt313Wo1g/RfMfAUOlNEv8JDXp0yEmKYFzE29ssEm9nx2t+4H6SauCY91ij6E+
	 Zvm1FBwXi5joZz7HMetu/pEIxyueTWnI7eMK1QXP1lIz6xqUApUinREq/bBYEylMh+tei
	 Q3T69GExR0ca8+1XUUYDik3bbcDcSq5ISjwbLutfcZgE3/fRafsYckm0kUNaath7GxXyi
	 GkZIAHaVi1pzjehIf/YyLtg/17IdiezFAwrtW8OHpcHW0iOdWnlHOuzoFu+nONIph7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
	b=3pXw0UM5mHmKENF1FU3DdrNJY3Aq+L6FRpxaIXqKxYdi3hJN+Xg4T0clFkYvMysBsp0g
	 W36WABgzed2kbdBSkkvjRvSEEQL/Z20nLRp8oHVT79TpAAE+PkgLsLqLeLqIbSYKrAJiZ
	 aXYLg22mvjSsP2jAa2MkUSjCp67er3ziErOeP2axtuAECFTvOFFUUV/yJuQjysUaQU7cC
	 IHyEO4Rofil42sktpUfFb8ZUWb3OvQiZYg5ElRoR82bSsimnA6JNGW7+0BKXz8Kmi1iaL
	 eiRKKbK0uw4WByVSFwhWxiNVRMEhWrSOSggbXJXvga+oTXYjrQZMi8FrBmSecs3D3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3gyi9O1;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE3C606A32E
	for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 08:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE3C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3gyi9O1
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd81927addso13202065e9.2
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 00:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582751; x=1798187551; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=S3gyi9O1j3cM58ofoAcHPknvCEWba/kvFt1U1iVdfEMyeOHvN0S64S3rhGQm/qpKVU
         6g4HttGF7tzv9DKdmbH+k19r6eBeeU936iNxJqdHYojlNTUw9QpWcBThK4jQ50tf6/ot
         Hh69R4vS++bi4tzWT3+WWv673r7NzUCmtvLyCr5roJLZWKhj9hIFrQZKSN3ZMGLDNhcy
         XclHURsMgREumFXhLNLDDlNjXKngpaypdvmzADWnOYeRIbfFM1Qw4i+BizIpb/4tfrCP
         MchKME4pqL4oLxRkx7Pyj/nhbNkeS287p0TKovKKEWF1adPT459yXWP9bkR4BjCZNyc8
         i1kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582751; x=1798187551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=m4o6l1H42Rarc1rwfSzZohu2D6HK3wtBaBjtxDvTPsaCHseUjWYmX3qa4kr/ICHyV3
         EvypqwqpFs0FTjB7CbNLmMzgOOV8yJ7FanRDdvkPz4YvaBKcrrgE7PCtvCweg3r81pTU
         wv8hD0exwP89II1IMqNBzdlnYLwwwTxneM6emO0/MeSDuquAngFx78R6FPB2iyviBBWQ
         tkS3erJEHd/KPnWKZEe7WQBsLxTU2pBO22oCbXJAVyiqypWu3Ccia1gfeo/8F0POAEUj
         jwENNIG0X/MpOEg6S16LonM1wLuhhL85YSo6UlQE1/4WHp/+9y1/bMYCFi8JKj8fTXSr
         BzTQ==
X-Forwarded-Encrypted: i=1; AL+hErE+3FIFbuQKqmZmEHpaG8AwAuxdefEPkIgDwrikvcaYpsBwzpJKtQloPXViKgUo6zQZksUGJHlBy2HZMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEbtk29+hOvAvW8n+mDzL3yftYTDDCkwJIujrWS0nOI05py4CM
	lIXDm9FcIRF/CKnzS+lZCPnpych5pORYACQzav77tVw9Y1tdjPMSxwCU
X-Gm-Gg: AZFdTZdpstiiLDbiwn4r96/5SW8FK+rSTHLrWL14GQfrqy8lHfMvDRtje8hx3zSYSra
	FZOEQRE3fmHzqRdYSxeQmA/XSb1Tv/ITzkw0CbSe9xLgvCimJeJskm6aulUxoCas76a9jBBQ4Or
	K3jjbYZ/8gKaMligjs1JjUyfJ4GDTIleRuJcPDoZumEbQKJ1IyTag3hJSS1Gu00dDBlOpv5Szm8
	dipKUscfpYzQBYo/zKZ3t/gpbj4JiZJRvgkxrQUeLuZWtKvTtPbdGgkh6455LOSVBhzQGJ6stzL
	XJqYcJnxtby4HrGMYta+ns1zgesMOwgiBFX4WyT7bYQ7fCcyIoiFzgbzvqMlG//IQ4eU4KBZTJP
	NEOCE3/qyCS9/ovwAcrOGOs3MaPCF8VxHAV2REVl4r/FsyqPfazm/JLjfqq/PVJ+tL0NCh80oM7
	mSfynQBDLTiAYw0i8suWq4jatVCy1Y4dLDyq5OK1JvvVwIRoWkYl10ET4pXrAzxvno4MBWqE4N5
	q8OEpkZz3fJ3fSIKN67EoRwIwVlzOm/0E79l/pzV1/2MNIZoHLFHvZQI+rrvVHc9jqkgebfR//M
	uByHUv9IVYDumZpT6evlvzHQxfCHYRGkXVQJeiHhGyA56s7r20weinQ08We7PO+X6kR0cXwY
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr18375125e9.26.1797582750933;
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm31147615e9.1.2026.12.18.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:28 +0100
Message-ID: <20261218083228.1748816-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com> <20261217100130.2445917-4-angelo.compagnucci@gmail.com> <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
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

On 17/12/2026 14:57, Krzysztof Kozlowski wrote:
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.

I sent this patch again alone, as v3, for the sunxi tree:
https://lore.kernel.org/r/20261218083213.1748415-1-angelo.compagnucci@gmail.com

Patches 1 and 2 are replaced by James Hilliard's v15, now in
tty-testing:
1a0defaa83220 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1")
031a3d6de3fb2 ("serial: 8250_dw: configure the Allwinner D1 UARTs")

So this series can be dropped.
