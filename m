Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939631;
	b=TicqRjj/PjSiRz1vDMccBF3cq6mpeTkJ8I8UUrvV07jMAMtE1BN+SifUWb+mjLTBLRWK
	 rpmt8c0QDlMUD8GVQwCLAX0UnputeD/Y/ivsMfG849rSWKHIQxXr/mReHlSCRscE4zkh6
	 Et+c0oBSpdtm44XS2Pa2z+OFS3sAy2rWrCC4HTI8/oSMx2TlMY07XNOfxZNdaZqL5UT8f
	 BAOM8L/A2UlBRUwmHIC04bDfwRqZ/4E2ucVVXDk2y5btn/AnRGSL0YaGu1M6x1HI0IeCb
	 +tVm6qKzaG7GWF2b2VgJSeearqtSvthWoL8XWwpILI5ba2ZwVmj0S0N5MXLae/zPVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939631;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q/w/z9MDc/SJWyUX7ARoE1WobC5rDeEuGh08+cJUkYw=;
	b=HNnWo3NBU+I+Esciy859jQqZCVdi5xUdiK6kMoyCY7zFMURKHV+0atfR73pymDvx0zxJ
	 xsPPd6SZUp8Wnj5zRC5mvHqh+Zc+LIWMXlQm6N6Hq+eoHFLmRFqfGqZi9dhr/u+UFSwLD
	 ZmNX0lenZLXZtIAQRAhctCQApAFEGIEBkcFgwf8cYmhz3auOHL9kppxZSA815FrVPiK0T
	 rcxb756CGfxVek3dygx6QB11S+cwIhWNwtGsd9rmpqWkDQKvQwDAvoPTbr/4IH5rjhZiU
	 Owj9t5FIAk7KodL3cGktfxt46OIwPXm0l/EqOxNq+Zkx9DEbs8yjrrDfyrzustqKxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNzHDSS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAE8606A681;
	Tue, 22 Dec 2026 11:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNzHDSS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78281F000D9;
	Tue, 22 Dec 2026 11:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939630;
	bh=q/w/z9MDc/SJWyUX7ARoE1WobC5rDeEuGh08+cJUkYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VNzHDSS3161Fh0tS+jvz1n0vm1SmfEaoz8BabN6paOv4ISnbQ266tQ7XctCjAudeN
	 wtH4iV7knWKsmWZAtcbvhIORu6JP7CFh8uFQKe+L9pKDTyIe6aHvCdSEFumPNlYQRu
	 jwlti94APXKt4NxxlaD/tfNQtPQ/fu6AD1eKDpzBaW5oiFA6O7IC4fA1M9XKec3QgO
	 tEanVKg/NBk/O8KoIpeo5/j0GdIf+qkLY7MmI/nAAlBKwXsGFiGr550nTTIDUclCrO
	 O/9RVQx4+RCT9Y84kSEUoxMmRfzOwaDLPFIY8qVnWvt0bYTe2v+sl46TgOQoKQsGmn
	 aosYJHqQUVQaQ==
Date: Tue, 22 Dec 2026 12:40:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: arm: sunxi: Add WalnutPi 2B board
Message-ID: <20261222-favorite-relaxed-angelfish-b08cea@quoll>
References: <cover.1797812116.git.iuncuim@gmail.com>
 <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>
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
In-Reply-To: <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>

On Mon, Dec 21, 2026 at 08:45:32AM +0800, Mikhail Kalashnikov wrote:
> Document the compatible for the WalnutPi 2B board, which is based on
> the Allwinner T527 SoC.
> 
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash

Please run scripts/checkpatch.pl on the patches and fix reported
warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
patches and (probably) fix more warnings. Some warnings can be ignored,
especially from --strict run, but the code here looks like it needs a
fix. Feel free to get in touch if the warning is not clear.

Best regards,
Krzysztof

