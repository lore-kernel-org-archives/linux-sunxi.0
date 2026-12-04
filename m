Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352164;
	b=t7r2ofa5cmiZ0k+CruOtH443LXM4VV1lfvm2yXEGBf5PmOcrStoBf5UWESFQ5NS9Sab1
	 A6XganuiWBSnxA6Vjr8+kPAkqDKgtw3H52LExyk+WbyCbS3/Qfhzaspj7LYHNtZL4ZCXo
	 9391+jLzmytjvRg1QUVUxtPRESdyQ+miuH0qx9lqwtECOTk4L3WRdd2sUknIeleEMd/H9
	 GM8SQgw0dfq5ylJGG2l15N7VLgXe5jP2D7khludZOnFXIvp/xH1hj8MnNabU7mFWEqf1F
	 sJHoAOv0XXMHkldEEZxrBCtGdAFyXVi51MMkX07uUriuaFr+h4lmCYj3A2bJSdN+nWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=lVhJpEdw99LlU35/JlF20oOqzsaCOUdOHEqbOuFmL3PN/F6sPBLcC+73664Rr/y52eip
	 4UPJX+8k2ErR8dz2ICPZxGM+KEBrK07XRaAR63swH9+/ih9T1jUgbDRy6vV/xvGZVvnHf
	 7FwQ2Tk5xPkYm8cArq6PPJxO36bfj8rNYUH7tPaVUXGNFRi4VH9X9aOF9pnjrEzNQiwDh
	 tP1HfLPUQBCqbB8pBt3o6AMs+0CJsAc/Tn2Yvg7eVzcVQsK+bUuq604QER8HYsgRBYUrD
	 BygWKRnBM2wG4XcdLs3A2HVN+3GpeFvS+PFGlwuxTLvTXP8hz9DzWrExgfKTYimaZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aT9H47u1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F7A606A322;
	Fri,  4 Dec 2026 02:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aT9H47u1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649981F000CE;
	Fri,  4 Dec 2026 02:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352163;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aT9H47u1tBhFBiDIyyv5VWS0rReCj6RF5Z/iuwwZw4fNUqzy8naHSrEbthy7oeqa7
	 aTEdoMM3PZa1vO2k06Fy2N05ykyd2rzBTCNWh6fnzao4yPcG9kzJZoDb9oC7e036Iv
	 3ObtlyQgE210ZLdG3A2agaFlqGg2iS7x5Q/xF2xZBQCPw+LjSisc1/9wMAUrDuKUWJ
	 exGpJ+iGYbjcuF/D6srE78f/wwKvrxfmoIKfUBTiwZKCgl0HtWo6PH0lUGBts6qE5+
	 WWxIlzE2BZG/RpWQ1M4hYWBZK2pbGDXo0+opQ4pQ1so8F8dda33tkv1XZAWJj36CQx
	 fwZLPbBpKgh+Q==
From: netdev-bot+sinfo@kernel.org
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 LABBE Corentin <clabbe.montjoie@gmail.com>,
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>,
 Jakub Kicinski <kuba@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: 
 Re: [PATCH net-next v4 0/5] net: stmmac: support ethtool rx-all on sun8i
Date: Fri, 04 Dec 2026 02:42:41 +0000
Message-ID: <179635216184.3305.6004264509964039731@kernel.org>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
