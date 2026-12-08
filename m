Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725808;
	b=pP9+AMYEHtxX7SzmIUlkKpIS/xtfPF+fy58wfgM42zIbmoiRXAmdcpFjeohg6Xxtc9or
	 MUM/ygB3dNlcR8PjIXY7IZuzIHxr4QHtoNIrMcTCeUc6pak87mP5idVWcPy65qAxCpCxB
	 ZOQoB5rlsiu34B7V1K/CPbJE6TdSbVTkXCK07C1KYkcKuafa0Rt8rVA80RqQ8HSncElb3
	 O9Ti5W81ETKPpOwx3Cpv5+tMDgGYZDgseG41+uSfrfU5I9KfKTWLV1YYFOtE34P4rtGOG
	 zbZ68FIB+fddv0SDFIYJHE1UN4giHYvigR6RY7bhjhAroUBy/uiV5VwBzo17IIsmTiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725808;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5eGeK0pscdOJAJZg5b6LqdSwwJcMOdTJR76PAkXsdUk=;
	b=lryhkBSNrkyL2NuYjSwEJMHvBQFVnRdsXHIkiavVX8HCKtTXUYPQrt3QP3UhXDmRlPk8
	 1Zf+CpVy+PMcM2nDvwVRWyRpK85tU6p0ZKCYPEnE8KTAe1ZiAVidAt2okEVol67WP2bU2
	 At3/3Ecn5UN0t+0/aiBa99ERTjwO8fUUsCz7ykTAmzwPxgCtptNGl86jhm/N/Yxw9950c
	 MUJzrbamskQTQeE5w7hmWKwPkXAvdNQdgiaRVe1ipZmEH9CL5bRmj2Zznh6C/Eg3SFkKi
	 n+HssecE+ZAz++F6fDga7ROoqSzKnDc8tWSPcLEeyaQz8kzYcaENY8SGhX7uGv1k1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAI7EtEj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A663606A335
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 10:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAI7EtEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6DE1F00A17
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 10:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725807;
	bh=5eGeK0pscdOJAJZg5b6LqdSwwJcMOdTJR76PAkXsdUk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gAI7EtEj/JkUfwJXi827IPloBA9ILCKXYImfR8TybauzzucC7MW5SnR8bORYihsyt
	 z3hPETkvj3kEMhNGOdfCaAkeJuCidxKEmiybBDsptL1Eh/yLfJiiRjWg71DVZlRnU7
	 AyXKDGms7Ecl21+CJOY9iOQ2vrnU8Z83/gMjymxFnksSAhmzCHYLnXanStXeuDFNXw
	 e8vvYIRSlb+DbVjKS6NqnE8vcIHsUippyx4WBj/qprPryMX3lnhiY9w6+zC6nAOjqe
	 PoGKvDl/r8jI+KJ8X/IVdYDAqMzWbS63amjcts/s2Vi5HNQ+KL9poh8DN2WwIz7SFl
	 Z3tNw/5PgRwOw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so1919991fa.1
        for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 02:30:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6E52p4IeOe2V7cP9YjG3dgi7WYJSJStj5Iu0G03ycxTupTnyS6OXh5HbxMCp/z/yUU1aMWWmqHdTfxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEXYSybB0vRmaW9gBjgKM6IdvX8/9wHy7imUOct6e41N32e17D
	e5APkQhpP1RxgqaWJ3885TVEy2hQpULQH2vCQS2yh5qnxc0gr7aj/lGIV9TgGEIKbAPOX8HRtvv
	LZ+O7c0kBvv0u/AsCsu14KjEX+2/1hlI=
X-Received: by 2002:a2e:bea8:0:b0:3b0:1749:a499 with SMTP id
 38308e7fff4ca-3b0367da4b3mr6610511fa.11.1796725805944; Tue, 08 Dec 2026
 02:30:05 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
In-Reply-To: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 8 Dec 2026 19:30:00 +0900
X-Gmail-Original-Message-ID: <CAGb2v65LCHjEvjw1DUmhzf7kR+YgcG1T=bNtqxtAvDFf=1N-OA@mail.gmail.com>
X-Gm-Features: Aa3M54osHJwoHFEnN6tcYs06ieSzX59coxbhS5pZi0IcHCB5ZlaRtbs08UtGJT4
Message-ID: <CAGb2v65LCHjEvjw1DUmhzf7kR+YgcG1T=bNtqxtAvDFf=1N-OA@mail.gmail.com>
Subject: Re: [PATCH net v6] net: stmmac: preserve RX checksum capability when
 offload is disabled
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Giuseppe CAVALLARO <peppe.cavallaro@st.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:35=E2=80=AFAM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> The GMAC, GMAC4 and XGMAC rx_ipc callbacks return whether checksum offloa=
d
> is enabled after programming the requested state. A zero return is
> therefore expected when hw->rx_csum is zero.
>
> stmmac_hw_setup() treats every zero return as a lack of hardware support
> and clears plat->rx_coe. Disabling RX checksum offload with ethtool and
> then reopening the interface loses the saved capability. Subsequent
> attempts to enable offload are rejected by stmmac_fix_features(), which
> uses plat->rx_coe to filter NETIF_F_RXCSUM.
>
> Only clear the capability if offload was requested but could not be
> enabled. Keep calling rx_ipc when offload is disabled so that the hardwar=
e
> is still programmed with the requested state.
>
> Found while investigating RX checksum offload behavior on H616. Maxime
> Chevallier reproduced the capability loss on AgileX5, CycloneV and
> STM32MP1 and verified that this change fixes it.
>
> Fixes: d2afb5bdffde3 ("stmmac: fix the rx csum feature")
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Tested-by: Chen-Yu Tsai <wens@kernel.org> # RK3328 and RK3399

Test was done by a coding agent, disabling rx-checksumming via ethtool,
changing MTU (1500 -> 2000 -> 1500), and verifying rx-checksumming can
be re-enabled afterward.
