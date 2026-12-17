Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519994;
	b=pE8nDVcduq1+Z46KjxlDAgDZvGN2ISGPwMnyGOopSFU+MORuNWjQUZxa3dPHTSxROc0C
	 I64+6sOwYU3v8/pM1BGoVJbpmHOjWREwbkjxZekiKhGRPRkNEqY/1pQUS5hApYPBmUcgg
	 2dmqrxerebHGyDo2jGQDoUfzLhAt5eYbWeFHYHt+NVOnbn0fOLLwLxVrAVQCf8epslSa7
	 8sBa+b72F/ooP9h5M8uhfLMRV1/m9/HIOeHymzlfpf9Rm8oiY2fFkC/+am5nSLU9EvXua
	 9r4OFmO/LqfslE0wAWkC2Dh2TpgdZoujV0fD0rsRNG6FSi3rZtyaxipKSTSBlCgxkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519994;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wh75zGj67WDXk0iYHTWl3NwT7fcZU+qd2OnGWn78VlY=;
	b=c1FqrNrnQLUkT/BqxRuA1p23jqLIdgDtZ/MDiluKB8/9YA7i93wVdtxOdYSHE6knsNng
	 iLmy50apiZP22CDCTPE8km9uj9fqU3cnJSTmewVNhF/hBceWOyB9etpgGSLsLXMyS0rIL
	 H5m+w/NCAVyG6kQhNeMyQgYeVPNRBQVQeMkcR21mpDL0JQVC7kOuYjG2vvlrovKhSFv5A
	 DEeatTjjbZybJzPDfUDadgBfUe+VOZgIOnknEnyqVo0z0J6bJl+UbYXVeFeEx795yyNJR
	 PP+BvYClqaqvFBFwu/Icfcg6DDdi/PjMOHxvtineolTfv0S26uCWIX04TCj3RHGRhjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h3TnY0d4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7B5606A31D;
	Thu, 17 Dec 2026 15:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h3TnY0d4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EA281F00936;
	Thu, 17 Dec 2026 15:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797519994;
	bh=Wh75zGj67WDXk0iYHTWl3NwT7fcZU+qd2OnGWn78VlY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h3TnY0d4R61v6HOyMCsMPE0unXHZ8KtiAaUtoV3jXh/j77qG1VwRBglhX135HaFMY
	 sqatMJGK4vRisHZsZ4lqXywrLtEWFOdAXkuO16FPXEJf32g3loCfUpDOgAqQq4GaD2
	 frYhdhLkySxcpg/RXESKL9/n8BcZ5t1aPHjlza3A=
Date: Thu, 17 Dec 2026 15:54:09 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rajan Yadav <rajanyadav0307@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY
 after dropping its reference
Message-ID: <2026121759-carat-promoter-daf9@gregkh>
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com>
 <sashiko-outbox-270100@kernel.org>
 <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com>

On Tue, Dec 15, 2026 at 08:27:05AM -0600, Rajan Yadav wrote:
> > Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add support
> > for the Allwinner sunxi musb controller") instead?
> 
> The unbind crash is a regression from 498dbd9aea20. From 6ed05c68cbca
> (v4.14) until 498dbd9aea20, sunxi_musb_exit() released the PHY
> reference, so unbinding the glue did not hit this use-after-free.
> 498dbd9aea20 removed that, and a bisect lands on it.
> 
> You are right that the probe error path is older: it has had the wrong
> order since 744543c599c4. If there is a v4, I will add a second Fixes
> tag for it. The maintained stable trees have both commits, so they get
> the patch either way.
> 
> > Can the usb_phy field now be removed from struct sunxi_glue?
> 
> Yes, it is only used in probe now. I kept it so this stable fix stays
> small, like the mediatek fix 9e849380e3f8, which also kept its field.
> It can be removed in a later cleanup.

Fix it up properly please.
