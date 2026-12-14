Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247515;
	b=VN1b/LimE5AfbJMROn3l3wTdooeeupXzOP8fUGno/WT7KkL9K8tfunMPhs9dDMMsjluG
	 ZG9vCT1nyseTxllrnTCFkJTbKJwd2quyM+SFa5n8v4wmev21VypLfmmxdqmZ+AA2fZUIF
	 +gSJp1NFDtLhTzr/keDy0HPV8CsrCByDUAAA3oU7DvklwZRJPKAWWu/ACdtphGvDjYcwd
	 hp30cLABkD+e4+As1qV2VvV67bQi2U20Vue5KxMKLlEJVkn6Q6v+Ku2be/wQcQUrGoq33
	 6fNmfb7sADficKCejv5xz+4ohLqqhBGXVCYs4mfrL27vLsLdAcNF4mDFUXCKzv9NgIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
	b=xOuyDmIib+VcKoAXq+yeBVypwo0M9XEjp8UbWDYc5ilRSfeLA3lwVcvIxJsTjxRQmNRQ
	 wewQCwfhJ+viFPVZ9DgiFLPDBhCl6KPBDc2ka8KEhRjUNt/4yIqRavxFepq6eU+t1AhuA
	 OcztzLH9FjNoeBR0f2QARGKIZQQ4H/CBZ4GlD/L42DFr0HRfVTMknXTQxUC/pqYVGXAAq
	 vV0C3xsKKsMIau73uqgzzJAbnKilNR+CVtn/7ZLl0vhm+bfszCNzxgL+R0CIpU2koVQ6C
	 lQgfHvEOL/bITsTtO7qwmYYfR/6RVr/OEXz6dNMZjdAk+BuGflQ+Z2RVgHmRqtGE8kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPqkDH4E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E89606A695
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 11:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E89606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPqkDH4E
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0414c1062so18294285ad.2
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 03:25:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247514; cv=none;
        d=google.com; s=arc-20260327;
        b=PzmoM2lmPujTUbxZdtQA/d4UU2+ZClV0xr1pyp7xIzlz6eD4VILjezi7dSM7VjrNUa
         IEPVxfk1+1UbnCPA2tKZcLyB0IbIH+XCEAvqWT9lY/QamyzTG7WUmkQtIiWUXOeM+L/w
         NpirS6iACvhCMcDkdtR2gqhYWRoYziYkPf2v232Ri9bxzhd19YFsblcyMwI7pH6bE4aZ
         tP9SNhfyYJrye5ktCLp0BY+YNyYKsizCVyZ5273+l2bgbNGsdeEe3ouDtiDYmy+yN2FZ
         1Y8FDdfFOMIBEoWOFvpd7LOrJwBqUAede1Ze6Ctt5PMsygIhLZ/QP9gE/QTTITn8Win/
         WlCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        fh=TBoSkwZ+jqrcQCbEDpVYLnAHAlZtJcoqmuG6DXNPI3g=;
        b=hQbTmx7E5RbZ+J6yBTBlCnXQiHgqXNnqZCWR8FUM2SwoNAdq7LHv9XFok5jbjO/r/v
         2/uZCoQkJKsGzRakzL3J1d6eOZDiwINrONg52/ELBxzYHMIHdkVEfeFPUfHGXGODoeP+
         CsZthjJnqgrIiVT5duq4/lo1cCAkGUN/ZIAvhMfAhQ1ep9+F9En/edJ2G5YUd5cs4sna
         d7Q5WfCoJvNB5yoHL1hLa3tm9xszbwXUqB1eCJ46hHLpuUYbqCLNvvHMqvqP6hIwWvDI
         b5SKuYnGvzb4Rk2kq0ghirtIG8ADlsfpXSG1pCVb/2/HG0/LNcNZQESsVhKzpJZ0boUJ
         Rqqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247514; x=1797852314; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=UPqkDH4E23lvqAukgSY43zKJGoBaqMMCcvDI4zxxpgxgcw9tQEQBufKO35qqW0eo+j
         aPvNPjLsqbKhktrFK3759rZNO8qJPU6XZmZHPkaAeQn7XmduEzDUBLGms7V8wm/lQFdZ
         5f1Ex3uA8MWu3GKsftJQBh3DkynTo1Pr30viTV3FmsOi+sQ1+Bz8bwnq84pPfBkrCo1w
         Oc2FydOZ2XtrXGuVBxE1XdYI4mxNuDR5iMr6e565P1ogCMSzcmZ9I7MSQR4V1lOBfySJ
         FydBE1JlGM+oA5yq0WhVXpBEHxz5cRUiy30zXS514SEQPcYVdfUBna2s9IfjJ+oQtBFh
         4jhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247514; x=1797852314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=cBiuu8wxo7NzOl0aL4TnRGo6nl1R3c17Gk4dDMVERImkvmeU6cDUz4lfwYBUQnju3/
         EU7aENlgdxQkLPZBuerepyhjJQfUeBPV3+amKcgFIk2p3n2mOfd9EyuDMHz+dbnSyiDY
         lS4hyMRjUC8TF+l4XrVzLHtBVaOUoVPFA5QPl0KsL7LeZXN4UWeEI+oM+6VYCnglnMJd
         SsoFS1EslIysqjQZo8PbeLDvH2FAjQH+fCrtK7VHKm7upUpZIJkL7ELMzcTnmaKeMGds
         /jk7N3BAz0bqLdETyXSPi3udUKaTFXTnxBFbDq3UM5povq3yCspRVUIFHjy/5roHL6ZV
         ykhg==
X-Forwarded-Encrypted: i=1; AL+hErFZ8YPACGNyr95vfFmrmXsUz7Wp84DRJeP4wmVJe6vgQwHmGzwx+8tv3pg2q5//m8J/JJijuFL8P+js0Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uERFTOUWJ7PjiRE9kCFqv2+Wmh7EuqC37w1/a6hBhQOggd246XX
	7eC7Kb0TnHsRFoXMHAwdSqAB8/DHLF1B+6aOb1hzmfnxiQs8Rlj7IbTueMUqukcSvDlFV5bCHYY
	jShgJMATwRm5f2zmiwfVm1yjDkNJB+HE=
X-Gm-Gg: AZFdTZcpaMETpZ48h5MzdNcrFT0h4RaYj/VTjW5AI2Cyzl4kq510faMSRDam1VhY4mK
	+coBC8ft/0yQwBrKdYexBv1vfQ5PxyhL4B6WrqQebrdA2IJTQ+uDbNBJAzEJLlE47lyP/DuOxCA
	TTa7PcQfLlH4IjnUSCE1MW8poVTTCxy+ZLG+pJqnPXe3o6H/DBGzAQPDo29conH7ght5rHchBqk
	3w4HlxlkrTgIr9WqT6+GB/+vciojySUHu+y6tjuAUVVZG24ozb4WzCP9y9Ig9rPjc//+a5+klv8
	iI1/GBKo3KjCWxTaSeMVB6/3qNLrbqwNvREe4k3IN+VPeuizm/e3vc4r3w3EWJzV7tp5UxK2/Zv
	+bGUPHcWkpn6kgl+4DCMonGGlQYnjWYJG+rxJjxl6nfSaSjaiOg2BSFZ+8H2nxGFx0okyanL992
	rdJWRXNlu1AaUy
X-Received: by 2002:a17:902:ce8c:b0:2f1:950d:f7ef with SMTP id
 d9443c01a7336-2f49f53cb42mr49620815ad.34.1797247514395; Mon, 14 Dec 2026
 03:25:14 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <20261210182619.377618-3-pmazzini@gmail.com>
 <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
In-Reply-To: <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 14 Dec 2026 11:25:07 +0000
X-Gm-Features: Aa3M54rqMHittXI4yqsGSM592jWvU50Unfhd5UfQFjJz1HnJEj1R-UI9LkKsGII
Message-ID: <CAAxh=jtci-wmVAiQy7dLV_FHGYvwvOW2hfgQU4nxW0c5ngV9Fg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Andre Przywara <andre.przywara@arm.com>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On 14/12/2026 09:41, Krzysztof Kozlowski wrote:
> And how does driver going to behave with older DTB?

DTBs from v6.16 to v7.1 have 10 interrupts (PB to PK) and work again.
DTBs from v7.2 and v7.3 have 11 (PA to PK) and break.
Their PA interrupt was added to work around the off-by-one numbering
this series fixes.

> I see no driver patch (#1) so impossible to say.

Sorry, you were not on Cc for it: "pinctrl: sunxi: dt: number the IRQ
banks from the first one that has IRQs",
<20261210182619.377618-2-pmazzini@gmail.com>.

> Please start using b4 to send patches correctly

Will do.
