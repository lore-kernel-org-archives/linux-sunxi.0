Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305972;
	b=X1FFrS+mMih85eM/VothAfrdw+BzFU71nP1s9/p5BCWEebnLMtykAI5geDPtNtP37DCg
	 LXOS4i7JWFmR42qyxVsNXhA/Cwy3yFIEEGsHR5e4HZop3uH0gbntyr/Nbz7koKIW1Ufpn
	 jIEZgQAVSXH6ebiaIB7SzRCe4kTEWPSj0fXGntfacZocKENHjp8QzzqHzjmPT/zMdO4fI
	 kc+hdaBVlYe2H0i0mUFdmNjNjnuxUgx7QvZVLTYsE5Q7tKC3RgQ2Uvm/w/Pso7ltUxb85
	 bi7kcswCFHkrH502CPhGmmRcrPUJXO92kyvi5BpW2jt8FYcTndZmB4lFieIvT4AesOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305972;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=2PjFr70K5g8FX3zQEOIFU4GBxcBrTxpT627EwK4D1H8=;
	b=Dk/HZP52g68zjtdAtofFnxGfAcXTZPbfmnQytKX9MTpR7SSWzCBPdMCtk7fvuhrh70b+
	 odKH1ao/p1/OBDbxQUJg+wlVDZP0BsqB/vFQjsedCeeStbMSRHJ4gEouBPBTQ85Uu+DYA
	 kapvTu2sfiODs8ub5P8xpzOEQtv/rCRb6MLSV4SLSNi2YWmYJQqqHXiB7SHjqUE8gGhWG
	 rYKf7cOeMDuT47XtjYBqxTIgUgLs1VzFl9MSAfGtooC8DQ1eOLcM1jcKBZKzPEawh7aH6
	 VCuL49G7PcCusyuWEu7pcIYIND7wG1QyspLi7yaWyV0zXpXIrk32DGKyTaGt4Rdq6ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNeXx1Eb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1F9606A32C;
	Thu,  3 Dec 2026 13:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNeXx1Eb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206F81F00898;
	Thu,  3 Dec 2026 13:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305972;
	bh=2PjFr70K5g8FX3zQEOIFU4GBxcBrTxpT627EwK4D1H8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XNeXx1EbXVW//mGUdCOi1hppR0Bd1KTFtzaSvcezOoMzzgNVFsg7wz+866ZoEkFFV
	 0oZanbYcYE6Hiz/WVSfFKU9zvHG/tIchpqQs/1nrmmCjaVWV9vU2AHwXykjiP+vNBt
	 c4h258HfrUtMAsDXs1ZDiYO0qcDeD5AJj/bJNEpry81nSn9RFzh0rTHpWRwmeshLy7
	 ziJ0mr80Ujb1WnjYeTf7IjHMpeBbSI8dIBcwPVY8sFvjB7HFbD25okC2g3sjF5XJIr
	 uf+WPK+g5SJ8pa02gOkkU+/37YzVC4AHGfV4WCa/pJckemwQE9EHz+ZNexuxH/ROx+
	 ycjN++ZjdB2Fg==
From: Chen-Yu Tsai <wens@kernel.org>
To: jernej.skrabec@gmail.com, samuel@sholland.org, 
 Tim Douglas <me@timdoug.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev
In-Reply-To: <20261201025741.74939-1-me@timdoug.com>
References: <20261201025741.74939-1-me@timdoug.com>
Subject: Re: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Message-Id: <179630597089.296772.11586749523783079461.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:52:50 +0800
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
X-Mailer: b4 0.14.2

On Mon, 30 Nov 2026 21:57:41 -0500, Tim Douglas wrote:
> Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
> These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
> and the PMU node in sun8i-h3.dtsi.
> 
> Tested on a Miyoo A30 (R16) with perf stat.
> 
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
      https://git.kernel.org/sunxi/linux/c/75daf142cf8a

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

