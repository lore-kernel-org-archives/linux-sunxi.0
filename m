Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102331;
	b=1KeciFOTq3lCPX6n7bYXsnboMLHd7RWg7lrnNqsutY98Uh1JSvL6VmJNLL8OzEgb5iQ5
	 Da0HgpiKBOzyV9yGLI7RQXBuWNzFQqseGkMDlKedS0zy0LO9aLCh7DQBryzB5CcbtrPUm
	 u5QqP3o4e3GLbls0rRvcjVFvaB8PtbE7ieifJS6Gu4m7jiB/a254HGoD9h87QFyZup72j
	 FuoqkstMmrhQff/6YDqAbEqVBmsVu538mW+gn8sLvilgZqu2z2XuvUVU62xf3gmPqE979
	 TkuB1BsrGyLJHEfvcABLo0S68sEfKzSP64zlt/qqPPSJ7j89PZZryhULgg/yPWkoShw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DtQ9frrCLWAGPrCQ5FEhKWs2XsvCcKqxPHD03KPnQ/0=;
	b=SFQN28B9PUyDMlyL/Bi5KKrZFnN9EXLqOVO484JCkOXujSV4QUbrzuUx+IC0YqjVKoi4
	 trk600TdHCi+0uZo3p6Xv1GxDvvZ6AApCu/+eSiKmjFHIb9g2GyH20ejmhRDdCGiMO2c6
	 qOVSIrYFbE4quUj0h/jiaKBKX/AdGgBo3FENtkBuB+vCDlP+8ECL1QH42/CeBuZs+1/r3
	 11A2b5B5k6Vt4oRpjuhlNYcVP+xGEXlIHfdQOxNDwZXcH2O1c7FyX4wN/myEknFiHl3PP
	 4nWDqiNP8dJ77bCDS3vu51X4PSnwMuifJ800dSzkK+ysHljtDMKTZe5Lip245eXYWWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV424t96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0B7606A31A;
	Tue,  1 Dec 2026 05:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV424t96
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F211F00893;
	Tue,  1 Dec 2026 05:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102331;
	bh=DtQ9frrCLWAGPrCQ5FEhKWs2XsvCcKqxPHD03KPnQ/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JV424t96XHB1N6cpxi8hq1XUjOhQsSdsjlTFhQMwwlwdd91EGZFV2WWn3Gr3qyYs8
	 YCbkFrdHL8tRCsAObQpw/hniVAkNoAAKu92IAnU1wIr1psN94FfitC99jBomsf+xVi
	 +owm6xhwLipWmAq+OtCmkEXu8vbZgW5OmhRv4o9+7slqefQihzVpwX2woDK8mdzJY+
	 vGqbb+aRyz0H1HxxRzRpxotvPuyI+80njudwX3e4HrLzQG2N36ebSOqZVAjfn4CPLV
	 x5e01JSwHXxNiLiOIyztR6tvlWBni7Fnxd2sqBBysv6xsVlpI1hQi7Gbr0Ap0kHZVX
	 +LDCNhe17UU0w==
Date: Tue, 1 Dec 2026 06:18:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Junhui Liu <junhui.liu@pigmoral.tech>, Jerome Brunet <jbrunet@baylibre.com>, 
	Pablo Mazzini <pmazzini@gmail.com>, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
	Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>, 
	Lukas Schmid <lukas.schmid@netcube.li>, Cristian Filipescu <filipescu.cristian@gmail.com>, 
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 1/5] dt-bindings: arm: sunxi: document Radxa Cubie
 A7A, A7S and A7Z
Message-ID: <20261201-primitive-augmented-oryx-10b18c@quoll>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
 <20261126-a733-cubie-a7s-dt-v6-1@gmail.com>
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
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-1@gmail.com>

On Thu, Nov 26, 2026 at 03:35:33PM -0500, Enzo Adriano wrote:
> Document the Radxa Cubie A7A, A7S and A7Z with their Allwinner A733
> SoC compatible. The initial device trees for all three boards are
> ready to use these entries. Radxa's Linux 5.15 A7A DTS already uses
> the same compatible pair.
> 
> Link: https://github.com/radxa/allwinner-device/blob/6d911d1582dcccdb5a4c38be8d3c1ee851019795/configs/cubie_a7a/linux-5.15/board.dts#L5-L9
> Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
> Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since v5:
> - Fold in the A7Z compatible from Vinicius's binding patch.
> - Drop Alexander's Reviewed-by, which covered the A7S entry alone.
>   Krzysztof acked the A7S and A7Z entries separately. Leave the Acked-by
>   off the combined patch since it also includes the A7A entry.
> 
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
> index 7da84e2de748..7a7f96f21f57 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -857,6 +857,21 @@ properties:
>            - const: radxa,cubie-a5e
>            - const: allwinner,sun55i-a527
>  
> +      - description: Radxa Cubie A7A
> +        items:
> +          - const: radxa,cubie-a7a
> +          - const: allwinner,sun60i-a733
> +
> +      - description: Radxa Cubie A7S
> +        items:
> +          - const: radxa,cubie-a7s
> +          - const: allwinner,sun60i-a733
> +
> +      - description: Radxa Cubie A7Z
> +        items:
> +          - const: radxa,cubie-a7z
> +          - const: allwinner,sun60i-a733

So when patch is combined into one you can spot the redundancy. This
should be just one list (items) with enum, because you have same
fallback.

Best regards,
Krzysztof

