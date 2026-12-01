Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134537;
	b=UGZy5JnRCVafyMfldsb8CBd48h8smmmwpZtKRac3oV4/XZa8VVFMmXK5rBX+bTp5mxuH
	 naEzOL1V875SQAUh6q3p94MAbvzQMZbyU/9y7HWC1f2ReTznCIddtj3dDTR35hfVHEWG2
	 NdZQxEcppxlpQl1RHupz7jf0wisB7EpIDoJjc6egOYY+qe/S+rJCX5/3pWn/TUy1wofTB
	 NhDJXilEv0KrjdCQQ3gAoevL1r+5HKymiwndwzP4DSl4HmvHcs8MJQgk6GVoJJUU8+ICL
	 YqK/EIV+Aqix0LzC6IBBlgIvIq6oOPu05OCPntm/dR/5DB4rGb/jkLrFQVSe+Vm/Xgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134537;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=CrgSDyVhiAy071Mu12pZjbbIkvF+2a7B1XJbGkrdqfE=;
	b=sKgyjRAFSJvneyyUAUKeHzBb/mvZaxisCUqkOgurMKKwbbAB9qw0YaodS3VhvvjQY7Qk
	 Whl2HsWKEXyeXfmJeYwKS8uhHM6EPl17YLtNyLFXZyPRGHVSbWm4/e+ULZjXvXZZy0+5s
	 0UB+eSXR4gXa8mp3nXJEtxzzVAYyT1g8/1//d85jwBPJpnF9vj4JPSNYs+DvCKujqIIPJ
	 qlpRDhI9Wy+sEdVrn5HkVwPQ/cj5V5aq3JB5dcXsfzOIkbm2G5sMQxcqVbSkSPZsLYpJ3
	 WTWhc3QMYdOR1S4NjGNihViXe4lAooOm3f4wZdBD4OjXsFRRPhf2+TAfLQczYFYyFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4HSW8t3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1309606A31A;
	Tue,  1 Dec 2026 14:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4HSW8t3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F69F1F0089B;
	Tue,  1 Dec 2026 14:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134536;
	bh=CrgSDyVhiAy071Mu12pZjbbIkvF+2a7B1XJbGkrdqfE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=P4HSW8t3mFD8aCDv41iCsb8/oFcDwFU1Wqwq2qRoXffeJNGwH9Z2sDxTRGsFdM9TU
	 w228DscTdkzouYPaTHm3J/NmEckH+QioGnPLUhewQA+9lQ1ysuRqQBoiBV9WGuOblq
	 RQ8DwhIoey2zr17F7O+tHuJ7VUzkeyAbJtvCt30Qfa15Ti8uJfa4Qf+0Mfs2Tdt6yZ
	 l2fZFiTErFckZzuRu5/Y1oBDQ+aqiWevI4pCWLluRGX/RZL1ywGYpLLhKm8BVKnbEW
	 DFDI8055xk5YvadxGi5/OtDlYfrKl7R4qPvDxSEgtbQaW9OTA+4EbFQJNy3Z/VyXCi
	 Pv26u9GTnBbcw==
From: Srinivas Kandagatla <srini@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Maxime Ripard <mripard@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Andre Przywara <andre.przywara@arm.com>, 
 Enzo Adriano <enzo.adriano.code@gmail.com>
In-Reply-To: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: [PATCH] dt-bindings: nvmem: SID: Add binding for A733 SID
 controller
Message-Id: <179613453407.216793.14988051423669498855.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 14:15:34 +0000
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
X-Mailer: b4 0.14.3


On Sun, 29 Nov 2026 23:21:36 +0700, Nguyen Minh Tien wrote:
> The SID controller of the Allwinner A733 is compatible with the A64 one:
> the eFuse values start at offset 0x200, and the fields in use (the chip
> ID, the CPU speed bin and the UFS calibration words) all lie within the
> 256 bytes the A64 variant exposes.
> 
> Add the A733 to the SoCs that use allwinner,sun50i-a64-sid as a fallback.
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: nvmem: SID: Add binding for A733 SID controller
      commit: c61fd1874f0b7a8bd4eb7045f1ec028aad61f4e7

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>

