Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873164;
	b=NtzGndcNwWbuhFxc2OFwqkX3Da2clyZT0zqK4ggIySUrLUKN9BGROSMoXz3DxlcODRjK
	 FxQuv3C+HB07/1wxYOlylmrr/DyN8c+BSRFUlY7DRb5WV7eE+fmknWMD9hINKab8oruZi
	 Ar2ivqldJ53quWJxvgknRyeLjXC6N7Lg8r0dxPgyVWVz1B51ZtNYrIwodakyfqYsfMhia
	 S23GD1IJlLDH8G0fKin18fkKzHCmfBTXCYSXOd3eRhywNcibGxKfHEm06rsl0pFudE6hS
	 49u6Wi48ndImdrRSo4EQAC63EgVioX58gIBi43lhnp9jL9/x2jxpADJCOP/LZzROSJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
	b=o2c9y8OcPQohyTgSY50Np2GJ8DCB7+s/IZvpfpcXJkgtH+r/bUAnBJ65I6dD1MRAkgHU
	 bGwaTk05XK1E4a7ngVQZqTGAuWgSKI+cR3sapzdNj6E4hDqs/0yPehY9h1x9jTukGOmGT
	 GmbT/SjDSt3yDZCglHAVTOV/wWABEt+gfrWqIisCtmKjoOm05+rsBdI8TOHJcuir9mC1x
	 6t9a9SZ3HP1+kUDRNs1vb15aIsqulBkx4rOvb38yU0ShuliwNL5lPnyZjvrrFBnvklWNl
	 3idOmzbtKGGDG22TTHBpML+wgVI83sDqgAxXUuqLsoKKQForQ8V+JqbQHiULkDN7D5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLEQbrZo;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4327B606A31A
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 17:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4327B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLEQbrZo
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866709790c8so473616a34.0
        for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 09:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873163; x=1798477963; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=VLEQbrZoEyiOtIf9McZ3f1oXExerTx7PLZlXDDXq0ImZRRJX6E3zjreMChQ1L1NZXv
         /+QtPspHNAMYZCCqZVDmJqEXQ8YxXmDK3a2FqgXKxjWnJU18va4g7/v5cAcWmyYdZdCE
         U111ijs6b+E9juntCFtGKIu5EVWPzyOhWBbaV03TU01sH6hEWyh9C5osMpfZYL9u712u
         +k8zCyHw86MEpGp8/jv7EIfvSwPHYqg0gEJWjhf3JS70PT8Dja1kJrMXZiKQ/ngretwt
         ssradFp9teGFy67kLN+s0Pv3EJtYyRguSLQc6U2K0LnzNeEhPEkvTA4XuMd9FTKLy16N
         Ya6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873163; x=1798477963;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=tKPxs7iQaOEoUfmYGkj2BlIiKdLKKOigrGnlDl/NJW000I+kBjrFfXi+9xmVkCUM30
         MdsR9u+jjQTuUzjOxRR8+x6IdeGRsvPO6RS8kS58J238PIZhqVpA+M3W5SmpBYzlE0+z
         oKA4If0eGmg9Q0vymWWtww6zn4NYkcLCCp8pK7BTojSh6hgOll95CBb3HNiAXB0h5ajg
         2mOsPSugPqUUKxBlf08mmVQ9/UeC8gVdvqhp2VLAISWeDHDqZAFznEhG2EUGY3VeN03K
         5eszTsNOozr59xigO8rnXi+AvehoNrRrJZmsaAyMjPKO8+iBhIi/Bkew5JAq126P3N96
         dbaw==
X-Forwarded-Encrypted: i=1; AL+hErFfROibNqBqeT2JGT43otn390sYbR8XkVRIaY7UN5sOjLRue5900THfOVQ3xqPykA8ICYBAbzWJALygyg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFChV4DeSogzqjPj0KXNgbZ3PmWVh0cLYhPOGdVdmqkLGJQrt8p
	L8IydVUjrqa+MOuyr8+g+FK8QNtiKxJfT7+2C+ebxn4dSW6/+LgrXQ7f
X-Gm-Gg: AZFdTZeFl4QtCoyDXTOoXQEZ9UxThi08YanT5a+T/qxf4OOGbcwOtczYvk4BMJKDpSJ
	YOXkN6G5Lu77wZuQ8pkJBEg1b8i9Svf2jxLn6StyevKrDuN3qAAtMLEHG/Sli8nLxOBJJgJ4gKa
	jR11HQH0/osqDwIEB/+gF69DlTUWddmSy77me/gvoTngzo6IybuIiTxaO9cOZk09Y4QmHCOftl4
	h/PofZJ7Gq30s89yvygAD80inChSJ80Kz3XYAq4SbdlooWzLdElf0J2HBV1WAq1Zea5cJHa4LUU
	mIKRSOntk9GU1IyyyHKY5Z7xsmHWoMV9y08jule66ZTd2l000PHp80m/5NoKkLa6s8RiiUNIExz
	plihHBVwdGazFfJ3h7SLRJJntN6L7W9uruUD2gWMb21Oz9IXX0YGufFTw2jEfbBujNcIvCZDAeb
	gc7ebala8CtAO2U8xMwFIZkCii3y5xNfs8Z+reBslGQXqkQ92vgLneV5vUFRhvG4XG0cIjzTRWi
	4M02TzxjJ14W3kK41Ijq4j/uL5neli6Y+0p17idekAOKCy3MUq7Z/LWhlfYji9ejXSmPNXeDVt6
	JjoSoNzq3yP2lt2fskDgrA8lV17zDD9u7HF9yOz0kids8/XHHKeMiW7UjzEDUGwceS9IM5NF+LV
	+C4nFdGVmJi7L
X-Received: by 2002:a05:6830:a20c:20b0:862:c62a:aa92 with SMTP id 46e09a7af769-8664ba30c53mr4260407a34.8.1797873163077;
        Mon, 21 Dec 2026 09:12:43 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm4557980a34.18.2026.12.21.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:42 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tim Michals <tcmichals@gmail.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 11:12:26 -0600
Message-ID: <20261221171226.2103024-1-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261102-warping-victorious-shrew-7cee1e@quoll>
References: <20261101185735.762559-1-tcmichals@gmail.com> <20261101185735.762559-4-tcmichals@gmail.com> <20261102-warping-victorious-shrew-7cee1e@quoll>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 02, 2026 at 11:19:54AM +0100, Krzysztof Kozlowski wrote:
> and here, same comments as for v2.

Yes, v3 did not explain why memory-region can have fewer than three
entries. v4 does.

Which regions are needed depends on how the firmware loaded into the
E906 is built, not on the SoC:

- vram: the virtio vring and buffer pool, a shared-dma-pool. Needed
  only by firmware that uses virtio (rpmsg). The pool can be in DRAM
  or in one of the E906 SRAMs.
- dram: firmware code and data in DRAM. Needed only by firmware linked
  to run from DRAM; firmware linked to the two SRAMs has no DRAM
  sections.
- trace: the trace buffer. Needed only by firmware that has one.

So firmware that runs only from the SRAMs and does not use virtio
needs no memory-region at all. When the property is present, vram is
always first, then dram and trace, in that order. v4 says this in the
binding description, the same way xlnx,zynqmp-r5fss describes its
optional virtio regions. fsl,imx-rproc also has minItems: 1 on
memory-region-names since commit ebb21cc5d1c0 ("dt-bindings:
remoteproc: imx_rproc: Document memory-region-names to avoid implicit
ABI").

The crash interrupt is dropped: the A523 has no line for it.

v4: https://lore.kernel.org/r/20261221165702.2096171-1-tcmichals@gmail.com

Thanks,
Tim
