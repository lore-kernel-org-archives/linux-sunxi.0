Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944310;
	b=VA1kBtI58PIRcPa912ITxQjQ5jcrAF465FS/HUBT7BiCUNPtwQRIMTgJ3HoOB8wXYvbV
	 i0smMK1P3gZTaI5i8Gx1JtHzJoodrvjBx/uO39tjcq9gIl5EW23/6luob4qb/hyfFyfKo
	 mBN5GOck4Sb7NDnobmKxQ9J1gQPnVrxz7kboFvzZUEnuLwqYlFz/3L9pwIl2hH3ctzkqK
	 0P6AQHB3NxzT2OrK0hrWWamoKhzSPqPW21TXeUr63nLYwaKpgy3J/wxXauzl2okHh0Vc+
	 oYEgcbO1o6ANiJXOq754EWWt3vCEv8JnI5vHhtfSeDcVYeyaRQSrzD7dQDbTjEGPuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944310;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cuPiOJj9z2nqLocv5+8ABMWAc81Qu0k2XLJrxoXRH8Y=;
	b=mYYYxAcqh9ZGwaAKoWKkKvVXmdkzJIWiZT/VykjDWtDCFRRjnf7wAAcadHxWUhn5zXAy
	 exwoPJtAQ/9Xp7WGb4MHECxqxIzqdXw+riH3rdQBAYgzi6y+RU+YrxXJYjAjwTw2iC+8q
	 JscwMZPFj34p4LMldO5xhGSbak2J2eokLhFXg365RL9sgOvq2wVBAMO+Ujq3MfHanczbN
	 Ki2Yx6uQCQry0YVL0nCxb0NanB2qQhl5+AdaDyGX+e14YFGD5yuA74YW4b+rM8IMoRcNI
	 KaS8pE4fb4rSOnrpfzeJrEGQPVXmACibc3NTvLMVnymLeBy66CufExNepuQ625xCiqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtPFOQuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3C7606A31A;
	Tue, 22 Dec 2026 12:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtPFOQuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E451F000D9;
	Tue, 22 Dec 2026 12:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944310;
	bh=cuPiOJj9z2nqLocv5+8ABMWAc81Qu0k2XLJrxoXRH8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QtPFOQuR8VHTA4d9b9CTBaMqRq4pUsvqpMNXsbNM2E9HeElLCSK0QnjK0XlIcDyUJ
	 H9wICSsYqxTsgjp06+oP7+w9XIj/3eT9XYTIg1MssR1SCy52R79keU9h+DLXaU+EMa
	 e0SZwR0B2QOa9/CLNW32cqTaMM+4U/D70bk4FWpqj4raLv/1vDiI10EJzy5tWyjIsh
	 HW5axLja86+JtCXiNNlmw3ZaGK5ir84wciz8Pr6AB1vEhJMAXk6BJrA2yEHBLJinlC
	 jPeHy6gHRLbxMfbRv8JWtnCie5KG7BLe21iUuMhLilufvl1EeQb1IbLIln4zA55CU4
	 ror6cH17WIw+Q==
Date: Tue, 22 Dec 2026 13:58:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Jernej Skrabec <jernej.skrabec@gmail.com>
Subject: Re: [PATCH 6/6] arm64: defconfig: Enable Allwinner A100 audio codec
 as module
Message-ID: <20261222-scallop-of-amusing-devotion-51f73e@quoll>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-7-alexander.sverdlin@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-7-alexander.sverdlin@gmail.com>


On Sat, 19 Dec 2026 21:32:09 +0100, Alexander Sverdlin wrote:
> The audio codec embedded in the Allwinner A100 and A133 SoCs is used on the
> Baijie HelperBoard A133. Build its driver as a module.
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
> ---
>  arch/arm64/configs/defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




