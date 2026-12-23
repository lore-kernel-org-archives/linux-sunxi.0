Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044913;
	b=rXMRcbPh2nCY1RtOCc+06JzZqFSROeytMUP4JGfALSZQj8esc5/RM8o64Bejlgv+q+gU
	 lytc7SBLrsQUust4Rx7OwJxxMaTlPcga7wZPPoRK88PRw161/AI7rM3grhEacCVp7UECw
	 cMBHAQdoH2S1e+keOaxRM9XoXRaxjsurU1QK7/i0SfW+fzoxZmnB8IZlvSfMj7KOiqSl4
	 skOnZ7dVOE0ncNfcluMbZka30Jk1/wX7ENyS40IWIKrobMEBXHojzvqMmelLmn7u2LWmL
	 acdUuGGGAe3LIeQqnagK3jhv62pXmS7XP0UHysQSk5tEXffK3ZdrTU6E5JVCs9UQLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yuAhpLPzXxmSjJDlQ9rCV5z9xy9aeZ/oqYOEKxRqIwc=;
	b=2IZxbGm1hUHeJoyn5e49QJnprPEID8t8nVK6yZ+ltbfDDNmR/M1ud4ZodPCxR6sLvUfI
	 NwMhN4s6B9A1A6V7w8OTWaj/l5eOclWsu9pwib7W55WOP+Hi46uw3lttNYJLntXCa25AC
	 sbIj1lpLSNzn7nXuQ43nU3i4drOW72etzvFzLPDTxve1Bo+j4SXn7O/I3ZV06Q88FwbTQ
	 X/qwRYjRdAZXDjxPvK8t6gj+i+bt81vawjmiaXL7emT5afxK3j6ALNQh5xBQbVUYEEBw4
	 v2fHph5FFIoDv7BWf3hctbik/GnSuV0DsWOlcDKE0kR7G+Nc9qYiNd2HNYdltswFJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dTB/VXWB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E042606A31A
	for <linux-sunxi@lists.linux.dev>; Wed, 23 Dec 2026 16:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTB/VXWB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7E61F000D9;
	Wed, 23 Dec 2026 16:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044912;
	bh=yuAhpLPzXxmSjJDlQ9rCV5z9xy9aeZ/oqYOEKxRqIwc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dTB/VXWBM4cPobI6GCKLxr6E9Z6BHYohB7Y+hvvFOsCi38GaK0uz87Lj2ZV9nY2nL
	 gp87JZFucy9AkBYreaCted7OyF0jCn8cFJweyfyq+n5GYbV5P85gy5AlMff/HkYl8k
	 Y9x0DGjBL8lifqqCT1JdI5IAxlLbphJ0RxbK/JXEcQp8FoeOXg+tdEiByUDD+tYg2Z
	 OgZEd1hBkv+1y1SdmGeNiYIAmBLzgOvwNjrRcBfawujRcE2ymMDyPl9+xPzgBaegWm
	 9k8jj8hXS7igDxeAEmpfKRGU95rG5CyV7CrzpLdzt50/WcQJQwPbQp81o0ypbZF37A
	 dX7meUvAEvEcA==
Date: Wed, 23 Dec 2026 22:25:05 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	=?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>, Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH] phy: sun4i-usb: Avoid polling just for ID pin without
 OTG mode
Message-ID: <ayv8ntuV5F2ZOPjn@debian>
References: <20261206043129.1383610-1-wens@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206043129.1383610-1-wens@kernel.org>

On Sun, Dec 06, 2026 at 12:31:28PM +0800, Chen-Yu Tsai wrote:
> On some devices only the ID pin is hooked up, and there is no VBUS
> sensing or control, with VBUS directly tied to system 5V. On these
> devices we typically just force the OTG controller to host mode only.
> 
> There is no point in polling just the ID pin if the result is never
> going to be used. So skip polling if the mode is not OTG and the ID pin
> is the only thing that needs to be polled.
> 
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
