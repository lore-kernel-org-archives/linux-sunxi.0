Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897120;
	b=gchfU4Rm8oYBOoCFGeDSd3AcCEgJToicNeaFqFNDCDlwXCFiG2Zwjcshp4To9PbR699w
	 qbDJV8TxnfEP8tLNtv+bPYUEbBK4tumnkI1TJbVnkXIzyBssH89TJlUYpcGckyNFFad1t
	 irMD0l2G5FS4Necmnbjp2iVKpA1xu9+WBY8urfI2VimGPgG8Z22K0qYIX/8GaFaoME0uv
	 39gANbBJc+kA0kpFoQNU9zCd3DoieivfV1NDDH/IhIAOMUliO327aNNjqax8FG5iBU+Ic
	 KkFyjjYXdLIbyey0xIvYkrdJDMEkpoAfq7ZcMuFxW1E8ClZvHz5xu/tWVI9ArnanagQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
	b=GVP5b8cOjXLq2VPh166TtvzXf1sTe2FUwyqFChbYjZpcE4K06uTRa0zMMIduvdFP48S/
	 QbKAa3A34M+MTK09VospCzd5pI5EDEDeoKRs4Xbpza4yZa78An5WhAJvcboLYJOC4ucij
	 20oxdOzSbxoZ7Qi1BM8qT260rOspCe80wg0u78FvoFJqTAAAL3koRPf+KfP6+BPMP4K/8
	 RCVAAQkb0e/8GGOfolYAt67usqwuN9wiMS7G7U0bk3k1LPGjKEjsvrijNF441qfLUS+bL
	 /urOVHhSmgVc6ZpItBqXSXMJX+nBcrlSGBkTF0euC/JGgybm8/EzlP3SVFV0/Kt2Qaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eO6haveb;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49776606A323
	for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 20:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49776606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eO6haveb
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6ddef424972so7328590eaf.3
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 12:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897119; x=1796501919; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=eO6havebJ/okK0IKpz2y7j3zV8KsCc/xNZGkrShk05Jt8lAaiQUsHkb9Lj04fvlaXa
         1jX7M9yGfvXYfNxKavNUvBfLDJrYoRbrSU8ps5rs5pBLzdn/2Sns0jwZsWMwhfHI6Oa/
         hdITbdLKnZSmh/zddr4YaIObGkTzq8nP43HsKIOTHy1PCHNPXOV4Cp+Vh+idwtrlfgUz
         upifAfPWhbG7gX0JkozRq1qmUgrgVdol1xqK1RQFWbqcvske5b/OmTvhfGHLiv0YCbJU
         RYdfkF9EyYsVkpvyWYfdmCXTTG3FbnCim9Ts3Z2nxgRjw13WiwOefxXHOrdfFxpqZoiL
         c9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897119; x=1796501919;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=hs3GuW9DGNn1KM8hl/hECga9WQZsp8b8zATWCuUeBDe9iDqR+kIC6LrcdimJvBMFxA
         tZL9JyACHxHMu6wefpsacvQ7gabwHuESmiWh41zY2FE4pPCy/wsmKFcYhk9fGVtPs+pW
         iUbpiDVl5GpPVNXz1iztjqrGRCqyhY3vfVmWie09TCMZ1Wr1Og/nEDqTQsV5hUqfc4Sb
         zxYGI2twa7u/krGrIEy/kV2A4emgXiPvvVXKK/GjRVJNROlaBMnNXtA6Ls/l84ph2s/m
         r3F+0q8YvhXr0Ynu4TRZDvhu5kToXOfnV5F+KzVgJ6LKyAYSrs6b8ZHZrdTJtJ1F2zfq
         ZGoA==
X-Forwarded-Encrypted: i=1; AL+hErFjQkR+QLwz+YXYWheAmPsLHEh+j78lAfJdTZmNFiVAyB3y3ixSqe5/Wm2pyfFWCp9V2fg9VWs66JsCqw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+o5pUg6Lx07srxxfwZ63VFSqiVFi69eVnz4y+SwT56OijDpIuA
	dnNdMQwZ8RWwZNRbS+frccZCfvNXFo8uzBK/WVa2/sahXmcVpbJCGOyy
X-Gm-Gg: AZFdTZevzxUiSSA0kEYeBPcoiTOQWCw+g7UpAR99JqcO8fqxY0qTLB1FDuXe29qk3Ig
	6VYUOx2xjqJuE6L1q7xK6N6UeopGjI2Vgc57oe0ganPFCfxAeGoBbSWWdUO7kqAeg0o9q5a8lhY
	AeVxM1I2KtOHHy6/vcrB497kuNluYpots1RV2hRmaVtAU46cew/vk9etBSjJzt1v2KqxGDb1yMK
	lVn+y/Uap3IoKI8tVux5EL+tyZBxv3RH146zuEMknEZRY7EPQV8YqxQnVdPJYjWiX/2QQVHQBB1
	U8vxe44FrZXqKxJ0AEj0w/HzETNWUEghTZpLvv81Wn9QoJnTEYAuW8aHcz8Mk8fFI7x0miZ1ool
	5kiuWZPvcZrZX5ctLHD9CYH0FDip35F+HZMbPEvp5RbrNlZ1YSoD7ylc5+JxdVc1Jo5MkkD//gs
	rsCz2J3izvz9vqueeMhOYfiFXGQBRm2aKDg5TyqU3FsrFWxfclISeTXkVYqknyoiwc4Lje/gThj
	0ht0cOymP8pin3MxhJSaJG/UNoE+xDi6h55IAHVDt7xnl3bMlYHdC0OCxaaBKLohCbSbH9iqckx
	1EdHQrnDa/tAC7q0HLIdpp0IoXV6/JnkswyYq2TRCAx25sOxZ3ksTXGeRaN2dPjE7Uk1f0feXwj
	+i1FqVw==
X-Received: by 2002:a05:6820:f021:b0:71b:7f47:4ea5 with SMTP id 006d021491bc7-71b7f477464mr9878661eaf.83.1795897119246;
        Sat, 28 Nov 2026 12:18:39 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dde05sm21011285a34.13.2026.11.28.12.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:38 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: daniel@makrotopia.org
Cc: andre.przywara@arm.com,
	jernej.skrabec@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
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
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Sat, 28 Nov 2026 15:18:35 -0500
Message-ID: <20261128-a733-dt-v6-06-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awrsYdpvQe15l8KX@makrotopia.org>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org>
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

> Please keep it. The Xunlong Orange Pi 4 Pro has an eMMC module socket
> on SMHC2. Alastair's posted board file does not enable it yet, but
> the socket needs &mmc2 (8 bit, HS200 at 1.8 V, hardware reset), so
> that board would be a user soon after yours.

v7 keeps mmc2.

> While at it, the mmc2 pin group misses two signals the eMMC socket
> uses: the data strobe on PC0 and the reset output on PC1, both
> function 3 like the other MMC2 pins:

Agreed. The A733 User Manual v1.00, table 18-30 (Port C Multiplex
Function) and PC_CFG0 (section 18.14.6.18) give SDC2-DS on PC0 and
SDC2-RST on PC1, both at function 3. The A523 dtsi has the same pin
group with both pins. v7 adds them.

No board in this series enables mmc2, so this is not tested here.

Enzo
