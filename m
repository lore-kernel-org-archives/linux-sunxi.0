Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782143;
	b=kcLxj3d/67X/0QO30Qv+1NzpTQyC3ZUqAifwYv+CSCeZaziBnaFkndhgFd4y++4GeStM
	 F5uyEydp52mG+liahf7j8EfwirxtMsTCSy2vikGwVAxLqU8ansdQwpJoRMZNmRUz5XdvM
	 wS40wUYt4jEEFchDdaXz26fNAQ2/S+tZ2lOlckkA/fDg+fAUVRqNeV+F3snpYH8BBG6sh
	 K8HDUlvAg0HMPksS4cJThjP0Uw8DPmQiuUuoFOihDsUO0m7JmSLgPA/+6pjY+iIID1nUh
	 DSjzvccEAcqbs2rZtQyui9LtuzvreyoBCcbMWeCZFGXIKBMGLEo1VYK895IjYDFmvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782143;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=nFq9CamdlU3KNnXMBl/h01h23AeNyYBo0nuLaf1zJ44=;
	b=gaR3yT1wPqK9SWygVRQxRsuIvdIekbDzLHErIQ9QG/5gyhBic0xr1j+yWVu7u2veEOE2
	 Q5ilpWCX4J5W449fnDgh4XU1ZeFdyPMQVi2RazhsqxkxwIR6zKHXzYb/oH+lpG43GoorT
	 QakTxvRYE///G2FchvEW2W/PxlKFx/+HTjlLhy75GimIioj7QH3wR31kYGFGyhC+ShaYJ
	 BC0ahM11coqynFnJrLqSeTLw9whrzpzM61uS+UZaBdq1JSbKgWahL0q8ICEIAacVFx2so
	 gS1+p19t6ej4nGNeAuKzBrE2N+p/6vOJy+cPGJOurHWayp50MG0t6FdZowfZywTzTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=Fc+k2ocH;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE36606A31D
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 02:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=Fc+k2ocH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796782133;
	bh=QVTEYBsfSBTJqkTjT43sGvi+Kd11Vc9u5VtHfxt8xcs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=Fc+k2ocHQvES5axZivUym1RCJmMRI8GMTT2bF0R+j21G0sf+0MKRoGVyv23/O2QKy
	 OCIrWjsanTmsuLApezp3vBOvrzS1vFoCyHBNSBlDuPMgvZfNooYxD03ZlsHygK4NQd
	 nFJpJ6Ug3WcMRlBZb836WxwYY03UwjbMxNRbYfNXhjq9/DJ+RCl2q2GZBT4pXdDVrY
	 vhqRVPT0On0+z+GagFmBaR2NoTJnDIj2+FZBuitu+3ThABy6C4SGY8B1BQqjyttPBn
	 tXG8DTF96VWT8/gp7NtY5Shf4LRFRQ6A8FQVpZ9hNyMr8uQRrCDeHghrkap/LXNM57
	 +Ug8GM2neAm8Q==
Received: from [172.16.1.1] (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 2C0B11C01B6;
	Wed, 09 Dec 2026 04:08:50 +0200 (EET)
Message-ID: <679af7fe2792dbbe6f018adf8e2849c3f9659e15.camel@rendec.net>
Subject: Re: [PATCH] irqchip: replace GPLv2 license headers with
 SPDX-License-Identifier
From: Radu Rendec <radu@rendec.net>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-openrisc@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Cc: Thomas Gleixner <tglx@kernel.org>, Nicolas Ferre	
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Baruch Siach <baruch@tkos.co.il>, Andrew Lunn
 <andrew@lunn.ch>,  Gregory Clement <gregory.clement@bootlin.com>, Sebastian
 Hesselbarth <sebastian.hesselbarth@gmail.com>, Jonas Bonn
 <jonas@southpole.se>, Stefan Kristiansson
 <stefan.kristiansson@saunalahti.fi>,  Stafford Horne <shorne@gmail.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Date: Tue, 08 Dec 2026 21:08:46 -0500
In-Reply-To: <20261206215838.253587-1-enelsonmoore@gmail.com>
References: <20261206215838.253587-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-06 at 13:58 -0800, Ethan Nelson-Moore wrote:
> Many irqchip-related files contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to fix a few formatting issues
> noticed while reviewing these changes.
>=20
> These changes were largely scripted.
>=20
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Reviewed-by: Radu Rendec <radu@rendec.net>

> ---
> =C2=A0drivers/irqchip/irq-atmel-aic-common.c | 5 +----
> =C2=A0drivers/irqchip/irq-atmel-aic-common.h | 5 +----
> =C2=A0drivers/irqchip/irq-atmel-aic.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-atmel-aic5.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-digicolor.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-dw-apb-ictl.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 5=
 +----
> =C2=A0drivers/irqchip/irq-mvebu-gicp.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-mvebu-icu.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-mvebu-odmi.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-mvebu-pic.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-ompic.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 6 +-----
> =C2=A0drivers/irqchip/irq-orion.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-sun4i.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-sunxi-nmi.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irq-ts4800.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/irqchip.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 5 +----
> =C2=A0drivers/irqchip/spear-shirq.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | 6 ++----
> =C2=A0include/linux/irqchip.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 5 +----
> =C2=A018 files changed, 19 insertions(+), 73 deletions(-)
>=20
> diff --git a/drivers/irqchip/irq-atmel-aic-common.c b/drivers/irqchip/irq=
-atmel-aic-common.c
> index 7a1d60ee0d51..f9d52436b2e4 100644
> --- a/drivers/irqchip/irq-atmel-aic-common.c
> +++ b/drivers/irqchip/irq-atmel-aic-common.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Atmel AT91 common AIC (Advanced Interrupt Controller) code share=
d by
> =C2=A0 * irq-atmel-aic and irq-atmel-aic5 drivers
> @@ -8,10 +9,6 @@
> =C2=A0 *=C2=A0 Copyright (C) 2014 Free Electrons
> =C2=A0 *
> =C2=A0 *=C2=A0 Author: Boris BREZILLON <boris.brezillon@free-electrons.co=
m>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/errno.h>
> diff --git a/drivers/irqchip/irq-atmel-aic-common.h b/drivers/irqchip/irq=
-atmel-aic-common.h
> index 242e62c1851e..0bdd7b985865 100644
> --- a/drivers/irqchip/irq-atmel-aic-common.h
> +++ b/drivers/irqchip/irq-atmel-aic-common.h
> @@ -1,3 +1,4 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> =C2=A0/*
> =C2=A0 * Atmel AT91 common AIC (Advanced Interrupt Controller) header fil=
e
> =C2=A0 *
> @@ -7,10 +8,6 @@
> =C2=A0 *=C2=A0 Copyright (C) 2014 Free Electrons
> =C2=A0 *
> =C2=A0 *=C2=A0 Author: Boris BREZILLON <boris.brezillon@free-electrons.co=
m>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#ifndef __IRQ_ATMEL_AIC_COMMON_H
> diff --git a/drivers/irqchip/irq-atmel-aic.c b/drivers/irqchip/irq-atmel-=
aic.c
> index 4a7935e75e4d..dcf5f307536b 100644
> --- a/drivers/irqchip/irq-atmel-aic.c
> +++ b/drivers/irqchip/irq-atmel-aic.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Atmel AT91 AIC (Advanced Interrupt Controller) driver
> =C2=A0 *
> @@ -7,10 +8,6 @@
> =C2=A0 *=C2=A0 Copyright (C) 2014 Free Electrons
> =C2=A0 *
> =C2=A0 *=C2=A0 Author: Boris BREZILLON <boris.brezillon@free-electrons.co=
m>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/init.h>
> diff --git a/drivers/irqchip/irq-atmel-aic5.c b/drivers/irqchip/irq-atmel=
-aic5.c
> index efc791da5832..f09086752276 100644
> --- a/drivers/irqchip/irq-atmel-aic5.c
> +++ b/drivers/irqchip/irq-atmel-aic5.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Atmel AT91 AIC5 (Advanced Interrupt Controller) driver
> =C2=A0 *
> @@ -7,10 +8,6 @@
> =C2=A0 *=C2=A0 Copyright (C) 2014 Free Electrons
> =C2=A0 *
> =C2=A0 *=C2=A0 Author: Boris BREZILLON <boris.brezillon@free-electrons.co=
m>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/init.h>
> diff --git a/drivers/irqchip/irq-digicolor.c b/drivers/irqchip/irq-digico=
lor.c
> index eb5a8de82751..6920c2abc94f 100644
> --- a/drivers/irqchip/irq-digicolor.c
> +++ b/drivers/irqchip/irq-digicolor.c
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Conexant Digicolor SoCs IRQ chip driver
> =C2=A0 *
> =C2=A0 * Author: Baruch Siach <baruch@tkos.co.il>
> =C2=A0 *
> =C2=A0 * Copyright (C) 2014 Paradox Innovation Ltd.
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/io.h>
> diff --git a/drivers/irqchip/irq-dw-apb-ictl.c b/drivers/irqchip/irq-dw-a=
pb-ictl.c
> index b3673bc1205c..b56eb2414d7f 100644
> --- a/drivers/irqchip/irq-dw-apb-ictl.c
> +++ b/drivers/irqchip/irq-dw-apb-ictl.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Synopsys DW APB ICTL irqchip driver.
> =C2=A0 *
> @@ -5,10 +6,6 @@
> =C2=A0 *
> =C2=A0 * based on GPL'ed 2.6 kernel sources
> =C2=A0 *=C2=A0 (c) Marvell International Ltd.
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/io.h>
> diff --git a/drivers/irqchip/irq-mvebu-gicp.c b/drivers/irqchip/irq-mvebu=
-gicp.c
> index 10ff1f49425e..6b7868ffaa4d 100644
> --- a/drivers/irqchip/irq-mvebu-gicp.c
> +++ b/drivers/irqchip/irq-mvebu-gicp.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Copyright (C) 2017 Marvell
> =C2=A0 *
> =C2=A0 * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/io.h>
> diff --git a/drivers/irqchip/irq-mvebu-icu.c b/drivers/irqchip/irq-mvebu-=
icu.c
> index 74ccf72497e0..e5da7568baf9 100644
> --- a/drivers/irqchip/irq-mvebu-icu.c
> +++ b/drivers/irqchip/irq-mvebu-icu.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Copyright (C) 2017 Marvell
> =C2=A0 *
> =C2=A0 * Hanna Hawa <hannah@marvell.com>
> =C2=A0 * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/interrupt.h>
> diff --git a/drivers/irqchip/irq-mvebu-odmi.c b/drivers/irqchip/irq-mvebu=
-odmi.c
> index 94e7eda46e81..9cf3e59a5a67 100644
> --- a/drivers/irqchip/irq-mvebu-odmi.c
> +++ b/drivers/irqchip/irq-mvebu-odmi.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Copyright (C) 2016 Marvell
> =C2=A0 *
> =C2=A0 * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#define pr_fmt(fmt) "GIC-ODMI: " fmt
> diff --git a/drivers/irqchip/irq-mvebu-pic.c b/drivers/irqchip/irq-mvebu-=
pic.c
> index b33f08eed98f..b03813ad348f 100644
> --- a/drivers/irqchip/irq-mvebu-pic.c
> +++ b/drivers/irqchip/irq-mvebu-pic.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Copyright (C) 2016 Marvell
> =C2=A0 *
> =C2=A0 * Yehuda Yitschak <yehuday@marvell.com>
> =C2=A0 * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/interrupt.h>
> diff --git a/drivers/irqchip/irq-ompic.c b/drivers/irqchip/irq-ompic.c
> index f0e0b435bb1d..8431ea072715 100644
> --- a/drivers/irqchip/irq-ompic.c
> +++ b/drivers/irqchip/irq-ompic.c
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Open Multi-Processor Interrupt Controller driver
> =C2=A0 *
> =C2=A0 * Copyright (C) 2014 Stefan Kristiansson <stefan.kristiansson@saun=
alahti.fi>
> =C2=A0 * Copyright (C) 2017 Stafford Horne <shorne@gmail.com>
> =C2=A0 *
> - * This file is licensed under the terms of the GNU General Public Licen=
se
> - * version 2.=C2=A0 This program is licensed "as is" without any warrant=
y of any
> - * kind, whether express or implied.
> - *
> =C2=A0 * The ompic device handles IPI communication between cores in mult=
i-core
> =C2=A0 * OpenRISC systems.
> =C2=A0 *
> @@ -55,7 +52,6 @@
> =C2=A0 *=C2=A0=C2=A0 | ompic=C2=A0 |<=3D=3D=3D/=C2=A0=C2=A0=C2=A0 | Devic=
e |<=3D=3D=3D/
> =C2=A0 *=C2=A0=C2=A0 |=C2=A0 IPI=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 +--------+
> =C2=A0 *=C2=A0=C2=A0 +--------+*
> - *
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/io.h>
> diff --git a/drivers/irqchip/irq-orion.c b/drivers/irqchip/irq-orion.c
> index dddbc05917c0..47bda261f243 100644
> --- a/drivers/irqchip/irq-orion.c
> +++ b/drivers/irqchip/irq-orion.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Marvell Orion SoCs IRQ chip driver.
> =C2=A0 *
> =C2=A0 * Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/io.h>
> diff --git a/drivers/irqchip/irq-sun4i.c b/drivers/irqchip/irq-sun4i.c
> index b095d45da75d..54f24c08388c 100644
> --- a/drivers/irqchip/irq-sun4i.c
> +++ b/drivers/irqchip/irq-sun4i.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Allwinner A1X SoCs IRQ chip driver.
> =C2=A0 *
> @@ -8,10 +9,6 @@
> =C2=A0 * Based on code from
> =C2=A0 * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
> =C2=A0 * Benn Huang <benn@allwinnertech.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/io.h>
> diff --git a/drivers/irqchip/irq-sunxi-nmi.c b/drivers/irqchip/irq-sunxi-=
nmi.c
> index 3a5e81ddcb7c..717bb375e987 100644
> --- a/drivers/irqchip/irq-sunxi-nmi.c
> +++ b/drivers/irqchip/irq-sunxi-nmi.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Allwinner A20/A31 SoCs NMI IRQ chip driver.
> =C2=A0 *
> =C2=A0 * Carlo Caione <carlo.caione@gmail.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#define DRV_NAME	"sunxi-nmi"
> diff --git a/drivers/irqchip/irq-ts4800.c b/drivers/irqchip/irq-ts4800.c
> index 1698cd8a43a4..dc4963d07720 100644
> --- a/drivers/irqchip/irq-ts4800.c
> +++ b/drivers/irqchip/irq-ts4800.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Multiplexed-IRQs driver for TS-4800's FPGA
> =C2=A0 *
> =C2=A0 * Copyright (c) 2015 - Savoir-faire Linux
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/interrupt.h>
> diff --git a/drivers/irqchip/irqchip.c b/drivers/irqchip/irqchip.c
> index 689c8e448901..0cbd36eebf3e 100644
> --- a/drivers/irqchip/irqchip.c
> +++ b/drivers/irqchip/irqchip.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * Copyright (C) 2012 Thomas Petazzoni
> =C2=A0 *
> =C2=A0 * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#include <linux/acpi.h>
> diff --git a/drivers/irqchip/spear-shirq.c b/drivers/irqchip/spear-shirq.=
c
> index 576e55569d77..063f256f44a4 100644
> --- a/drivers/irqchip/spear-shirq.c
> +++ b/drivers/irqchip/spear-shirq.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> =C2=A0/*
> =C2=A0 * SPEAr platform shared irq layer source file
> =C2=A0 *
> @@ -6,11 +7,8 @@
> =C2=A0 *
> =C2=A0 * Copyright (C) 2012 ST Microelectronics
> =C2=A0 * Shiraz Hashim <shiraz.linux.kernel@gmail.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> +
> =C2=A0#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> =C2=A0
> =C2=A0#include <linux/err.h>
> diff --git a/include/linux/irqchip.h b/include/linux/irqchip.h
> index bc4ddacd6ddc..b86f8524e32d 100644
> --- a/include/linux/irqchip.h
> +++ b/include/linux/irqchip.h
> @@ -1,11 +1,8 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> =C2=A0/*
> =C2=A0 * Copyright (C) 2012 Thomas Petazzoni
> =C2=A0 *
> =C2=A0 * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.=C2=A0 This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
> =C2=A0 */
> =C2=A0
> =C2=A0#ifndef _LINUX_IRQCHIP_H
