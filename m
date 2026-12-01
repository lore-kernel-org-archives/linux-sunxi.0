Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.4
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136721;
	b=wWpQaJDRynWmQakxUL9x2C2Fvyo5+6t3Wbu0N7A01XHcNr0x7REb7+153kc2zXsEZrZ3
	 psYSDckj8YbVjoWnVWHdwFEaOeZJOdKkUS1Blxjk2/fqERXyxZSxXwYEe605pi+NCbv4T
	 lvy9ZDmxbABw54MfVvFLy0BF/qTiI+KNT7b7YT2mLta0moqsEo29xqsVfhTHvcoxIloJA
	 SIswcQWcBxNR0ojtZ8jKNbx0qQBH7Ch92dYboiEJAyTEraT8R0doPfVU4lW95M3V2KIs4
	 Anbdltp5+xsWFsl9X03zEQTHE4CBcLjDJuVEt+sR6QaIUFlHSMd+WBfKgqIsnPahhDA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136721;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gBiFyHxDBg1iqzrfc4AJO28N/1Pb4KMja/F4Bgx5KFE=;
	b=JOVpZ0xSi7HPJPDcwPhf5ZTstYn0oxaA8jdgQazGiyBuP6xhfoXXxokjoqIaf66GjBq3
	 lFhaQBG1+uCuhCA+/wQqG2qKnTxuBO/KNWCoX014h/NSDRuVtl/QoBE796ksVl+b6HSwk
	 kjQZ72TAzRwdt7YVmrVBp0NdtQ2a+FVAE3OV4GnDBmnOvJnLDAiQaSkjbrXLc46uCQcVK
	 yyXnA64YvpfL0WYRCcuAMs5NaFoQ3TOGg386otAwcJT8eEQmlsacJ+ltYKkU+b8YhZuEV
	 dbqNFto8yHUReX9l2D5ZoVWobHLgozne82z5lszcNGi2kO8JDpg31Hw+etuLf4AaeoA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=QO+050HY;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=QO+050HY;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.4
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013004.outbound.protection.outlook.com [40.107.159.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85715606A322
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 14:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85715606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=QO+050HY;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=QO+050HY
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=GKh3nD2Kh2n5I3+4b//bpa47aW1EO4AuHvpKnjh7qECe/65/Frp9nsuKNNsFnAqJmq/iJteXpaCshnceRQvlzB7KruQMA0cM41xcLoUTizuykUJjcWaU5+85d5toOnZD3EbnzCZ1NdolXx6UhAod5eVBR8k6dJY4A8n3P8ryUhp8hsPZmn4Ebu2tpFMr62qb3DwjEJieHw9e0kcvyZm947QswW/aTw2FSXdqrmew0ZqT7Vovo9YQB1E+8csfMRI9c+d3DtxSnUBhZChYEoC4UHuRP4XkoKkxCu0B4//bAGvv25a5ONSlYouseMg0WLh4WCerpr80d6robOWElRZW7w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gBiFyHxDBg1iqzrfc4AJO28N/1Pb4KMja/F4Bgx5KFE=;
 b=Hch2bf3tzS9fCDGEc4Jlf6cthheIAfRMw+6aHpTo2v02tXHzaJBrOEct1dGo2j18nln2jg508Xx4mujpBXoJk9aWHy7X8gGofabRhsa2x58aYty7LqVYHFwWzq0b0QuP56Iy3KYT/4rn4HaKDPE/MEEnXXU6oHtc0E/W2t/8vqsDyOO4LOmADPGqmfDxUigT/pxPYyBB56VTHRWSk2riV7jfq/9fbifHUiQtOGImmgnexi3BcSe45+BYLT9hFnJddhxBCk7kGcce3kJ/la+y3zgguKAlsIrqM2Li+q2SRFbAliqz8tguhAP+QbUYYNzCFQn8/Jq5UnxNxzIsbfXKSg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gBiFyHxDBg1iqzrfc4AJO28N/1Pb4KMja/F4Bgx5KFE=;
 b=QO+050HYQErVQLLpiL8q2L3o1nD3Gte0cW9sS9bVdGIUyXy8Qju1KWJi31t+eE0+OhEkSQFtpp2gGNv2R2+AYSQqciryGtG339zBsw3FOmCgxZT/raqoDH3XkyDp3kIfsBwwTNrjZ2tjOox5XpU7uTukZ1UX9Hr95SkyaMMZuMw=
Received: from LO4P123CA0016.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:150::21)
 by DB9PR08MB11924.eurprd08.prod.outlook.com (2603:10a6:10:601::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:51:54 +0000
Received: from ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
 (2603:10a6:600:150:cafe::8f) by LO4P123CA0016.outlook.office365.com
 (2603:10a6:600:150::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:51:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6B1.mail.protection.outlook.com (10.167.241.88) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 14:51:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FgwPv1Wt4+fRGT1o1xf9cP9D2lZYAvvHcPjkjHcYtT0LAHMqvVUZ/0rCXoJuI/tuCXUPoP/DVH4OFt1uluTg32wUMESORlISbVpuudm7HTvkj6t0Ogrf2hwR7UZQgSCM2Hm3M1BMIB4FHdFnQpxcwJknOVfNqrVl24mtVoZo5OCucj2Zaw/475okWv2noC4ZoaCY6XM0JowKixwM1TEOnYX8nn+pGXvLzq0C0zI+vNSUC/UDF3SnXA5KrnRcqs78mFcjdsj5Cegx/swof/jlTwgmpoGoSxsjNrZCZKbIpgoEZ4RxlMIAyNvJfRlCaGA6lx1gQ6Zad+O3UnCBJmEE0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gBiFyHxDBg1iqzrfc4AJO28N/1Pb4KMja/F4Bgx5KFE=;
 b=DU8A0xhzGrcvrxEQGRmO0oFNhmsPrzYEoSDI2wkwjeFjcLuebsHVv9MLQ7IEJtvbvSY/kwB7SqcvzRdFbOBU6fWZHLVFq/drXfd2BcYHSC8+v7rp6H6dPU2eRTw8AdQJkBAf76KQnR3oIHfWn5c0iUAkP+AxLFxiaBorDGFSM8tKhA241FGAznXF8C+ZJ8hKdMeN9GwWWlyYMOWfp5Khsz8OqMC6sU9E1SbIK/rdJQbDjyaZI4Rh+W7QA8P79ALRp3lSs6tZXJcev/762hLDi6eLAKTOWHJ29aobS6il/so4IrkeVpd0kJsQaLQ9WTtY+rUNtyoLZAJyrQB+w1LPAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gBiFyHxDBg1iqzrfc4AJO28N/1Pb4KMja/F4Bgx5KFE=;
 b=QO+050HYQErVQLLpiL8q2L3o1nD3Gte0cW9sS9bVdGIUyXy8Qju1KWJi31t+eE0+OhEkSQFtpp2gGNv2R2+AYSQqciryGtG339zBsw3FOmCgxZT/raqoDH3XkyDp3kIfsBwwTNrjZ2tjOox5XpU7uTukZ1UX9Hr95SkyaMMZuMw=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from GV1PR08MB10370.eurprd08.prod.outlook.com (2603:10a6:150:a7::7)
 by AS8PR08MB9412.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 14:51:19 +0000
Received: from GV1PR08MB10370.eurprd08.prod.outlook.com
 ([fe80::722:98ea:caeb:b988]) by GV1PR08MB10370.eurprd08.prod.outlook.com
 ([fe80::722:98ea:caeb:b988%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:51:18 +0000
Message-ID: <8c2bc84a-0201-4d91-99b9-cbb081c40c6b@arm.com>
Date: Tue, 1 Dec 2026 15:51:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: rajanyadav0307@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Paul Kocialkowski <paulk@sys-base.io>
References: <20261120-k5c-dt-v1-v1-0-d9681df67bc0@gmail.com>
 <20261120-k5c-dt-v1-v1-4-d9681df67bc0@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261120-k5c-dt-v1-v1-4-d9681df67bc0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BE1P281CA0304.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:85::11) To GV1PR08MB10370.eurprd08.prod.outlook.com
 (2603:10a6:150:a7::7)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	GV1PR08MB10370:EE_|AS8PR08MB9412:EE_|ZR1PEPF0000E6B1:EE_|DB9PR08MB11924:EE_
client-request-id: b167c93e-05c1-425f-b4d5-987e789a4b7f
request-id: 4735e3e0-c4e4-491a-8a5c-08df4fba8e8f
X-MS-Office365-Filtering-Correlation-Id: 780c5b0c-c268-4c40-0a65-08df4fbaa354
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original:
 7filnbgeOXSnqdKevts6xUSA9DvVJXYqt8tosmUF4ZceSS00Se/M/6xH/LpEY/35bL9Zy4qtT8dbCAxFmHVGVJJmjGgZtJ86bKBxscxlwI1hs4o9vwqEjs567PfwjxBfEX2yYPNz0dYxfDYrYDrguozi94GL3xhhtwJQFDvcBzvKfHSpaXPBblO01nuVJcAq56jR6Fx2iO60/8qJYsX8/gwQ6Qlnxqq/q88Rmu4nfqNzrSyBbqAux2oCHgRjL4o2doNQqIFpXloM5KTpBYzm9JEEUN2mfy5WlMWuc32vFahl7sGZnzDrbpfh2TGxbn7DwD37H42lq8CFNKvyYUqJ3uq+q9ht/7f0YVXlWIopHyvfaSQLgoQa8rXTQSc7KNtrxKxzc28EhiVneWumHR9ERaPYKNqk2xC6+dJ4yVXYpw2puq9/6ZOq8t6huX4ig8vwj9wIP2ZVcME5RoCnUNjIluBxAbQyglod5cy9nau0y0qZPQEKuKKDzKCc7YganstqsaZttY89jIjtgjPCR2kkQSemNFbnLqvhDhEJwwI7eZdYOJlKVepWsSxnHFep+tyV5F1g2rZSLFjOAOnVKLc+UQ98jYJ7d376QyyB0WPvxjg1HE+ZCHpEqbsthRWngQEh
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 Jsv2wDp47dsuK4CPl6vlqdUIdnn4Y6KcX5QRJ4bQGp9f8W8tvpGuzqE1tlL0PFUFawzp51KpgyeVvSPStKeZyCslhB5Qdag1RN16+DQ7AfnCHBaRIgkano3DaDuLyk/Df0KKl+5cNnj5e3yGRt0EMEHil+TzUggsP9e70Jtx/BliuMIKtTNWvSUz+Ox3sR9VkW9K3W/hszez5e59gbQU3HO6DOmFAc6hlJWqLg/wOToB6DBL8AfZzfCu4mrhxSxoZZTY/NA8PnqZxENZT289HNoQO8PCOc2N5Mgfl4Qk8KwJdyh3A0CZ99Oj1H3NH/fMDrz6DwKaxtj+r1W5dHleBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9412
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4735e3e0-c4e4-491a-8a5c-08df4fba8e8f
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|14060799003|23010399003|7416014|35042699022|376014|82310400026|56012099006|10067099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	tw8f0ydg7yhk9a9MjsscwRjHx+Hfjyrz6miZPSRj8dTkJI/N8RF5Q46ZnHXp8fmdaMulf2h6cEJGewiHPr1GDy9MUAphX1Isf+106RJATtmAQ475ewNw9nJkcqGuToQ2RKhjb6SyEFRP2nP+SuKkQ1u99e+KpRI4eZZ6zT1Pl4Qcl8WZxObxtvlxhFiB4wo20v11OWb7O9Y7O2zOtqZfKwkgAaXYn59JZezGVYYItBJHgclXAaMX5vvZJTFkPzr/sPjX6qkLl7090ukliZjHJGatUBW46HTE224HJvBMqyl1Z6wuIYZLpZewaOy0LGDO/cx7RKesQ+YoZou70CnfJGCUzE060bngneH5TJ98iE4xeJhKxhW6Sz4DONwpHACKhsj6WQg8aSunAtDOld+iiZW6+wnFDdmHsET/hGJ8Tq3Itoffz+3u0WhMWKUgyWM/Er7+YfHTC/dmMRm7nXIMaIYF2vpYRpsQMhCtZmVHxyUfyZ6kcL/k8ZKPPhlGJQdPx3+ASu30pa6Rc1Qix+xgU83ldOpVy40itHxTL8Fgd3+HXmxqYra9wUlnKMgHSD9CSNegdK8esJTKLrJyq301WS9fUay4QIzRA79VfxWVZGfMFIK0Cqr/pOX1ybgP5FKjU6310M2qsCTX4vV31dMDjSRBraAxVsCgX3i75J8FnSY=
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(14060799003)(23010399003)(7416014)(35042699022)(376014)(82310400026)(56012099006)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tq8gVhi+f7mbVcy1WfxAnpjw2kPPNdjK1JGpsFJU3PEUlQWd10sQvxXUum2P4etjr+gExK1+rz/4MD7Sek4+CFyhplrmGaQx+hgJt+cp9FioLGEIFZDpTHDMY85Y3/P/MgUQk3S9PdP/6Jzn6Y5nfYaqSZ1BUrUlpsVteG4oCiDKxQtLxnaB60hGp5Qe7htNkyssd8yC5uRPL00OzDxmjBNfDADuYjmhDa9GCHWNa96TasFBuvCezzzbiVmZ2BgdstiPkuvOi0lpE10P+i4CVExiohmWncUvcBJVrIzjcYGV0cZ8VRwvabEsTU25N5KEmjKOJ/FQwfnKwe1KoTRRx1ncNLLLzVhdo0U4jFnVDFEXBoncn+51hxXTC5ryzkmyZgFwf/61Nhltl+rif6hegWaLX3gFlGUwqGNHfr8J9yRhpEyYlQMFefXM2Wz+tczH
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:51:53.0926
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 780c5b0c-c268-4c40-0a65-08df4fbaa354
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB11924

Hi Rajan,

many thanks for taking the time to put this together and sending it out!

On 11/20/26 08:22, Rajan Yadav via B4 Relay wrote:
> From: Rajan Yadav <rajanyadav0307@gmail.com>
> 
> The KickPi K5C is a single board computer with an Allwinner A133 SoC.
> Mainline Linux has no support for it yet; its factory firmware runs a
> vendor Linux 4.9 kernel. Add a device tree for PCB version V1.3, which
> has:
> - 2 GB DDR3 DRAM, 8-bit eMMC (HS200) and a micro SD card slot
> - an X-Powers AXP707 PMIC, which drives VDD-CPU from DCDC2 and DCDC3
>    in dual phase mode
> - a HYM8563 RTC on I2C3 (PH12/PH13)
> - power input through a 12 V DC jack or the USB-C port (5 V)
> - two USB-A ports behind an on-board USB hub on USB1, whose power
>    switch is enabled by PL8
> - a blue status LED on PL10
> - the debug UART on PB9/PB10
> 
> The regulator assignment and the pins come from the board schematic
> (V1.3) and were checked against the vendor's device tree and on the
> board. The pin bank supplies are the same as on the Baijie HelperBoard
> A133. All tests were done with the board powered through the USB-C
> port.
> 
> Mainline has no binding for the AXP707. Its chip ID register reads 0x51,
> which U-Boot's AXP803 code accepts, it works with the AXP803 driver, and
> the vendor device tree also describes it as an AXP803, so the PMIC node
> uses the AXP803 compatible.
> 
> Not described yet:
> - Ethernet: the board has a Maxio MAE0621A PHY, which needs a driver
>    that is not in mainline yet
> - the Wi-Fi/BT module (VS6621S40, Seekwave SWT6621S) on MMC1: there is
>    no mainline driver for it, and in my tests its SDIO card did not come
>    up after a cold boot, so the slot is left out until that is understood
> - USB data on the USB-C port (USB0): the vendor's firmware uses it as
>    a peripheral port, but I could not test that yet
> - the RTC alarm interrupt on PB8: first tests pass, and it will follow
>    in a separate patch after more testing
> - display, camera, audio, the IR receiver, the fan header and the
>    battery connector
> 
> The CPU uses the A100 OPP table, like the other A133 boards today.
> 
> Claude Code (Anthropic) drafted this device tree and its message from
> the schematic, KickPi's documentation, the vendor device tree (as a
> reference for values only) and my board measurements; I reviewed it
> and tested it on a KickPi K5C.
> 
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Link: https://lore.kernel.org/all/d4d89cf9-884d-424b-927d-5b6692f50327@arm.com/
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
>   arch/arm64/boot/dts/allwinner/Makefile             |   1 +
>   .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 228 +++++++++++++++++++++
>   2 files changed, 229 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
> index da39f02252d..0176de509fb 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -25,6 +25,7 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-teres-i.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h64-remix-mini-pc.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a100-allwinner-perf1.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-helperboard.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-kickpi-k5c.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-liontron-h-a133l.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-teclast-p80.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-bananapi-m2-plus.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> new file mode 100644
> index 00000000000..ce977e9edbd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> @@ -0,0 +1,228 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Copyright (c) 2026 Rajan Yadav <rajanyadav0307@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "sun50i-a100.dtsi"
> +#include "sun50i-a100-cpu-opp.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/{
> +	model = "KickPi K5C";
> +	compatible = "kickpi,k5c", "allwinner,sun50i-a133";
> +
> +	aliases {
> +		serial0 = &uart0;
> +	};
> +
> +	chosen {
> +		stdout-path = "serial0:115200n8";
> +	};
> +
> +	leds {
> +		compatible = "gpio-leds";
> +
> +		led {
> +			function = LED_FUNCTION_STATUS;
> +			color = <LED_COLOR_ID_BLUE>;
> +			gpios = <&r_pio 0 10 GPIO_ACTIVE_HIGH>; /* PL10 */
> +		};
> +	};
> +
> +	reg_usb1_vbus: regulator-usb1-vbus {
> +		/* USB-A port power switch, also powers the on-board USB hub */
> +		compatible = "regulator-fixed";
> +		enable-active-high;
> +		gpio = <&r_pio 0 8 GPIO_ACTIVE_HIGH>; /* PL8 */
> +		regulator-min-microvolt = <5000000>;
> +		regulator-max-microvolt = <5000000>;
> +		regulator-name = "usb1-vbus";
> +		vin-supply = <&reg_vcc5v>;
> +	};
> +
> +	reg_vcc5v: regulator-vcc5v {
> +		/* 5V rail, powered from the USB-C port or the 12V DC jack */
> +		compatible = "regulator-fixed";
> +		regulator-always-on;
> +		regulator-min-microvolt = <5000000>;
> +		regulator-max-microvolt = <5000000>;
> +		regulator-name = "vcc-5v";
> +	};
> +};
> +
> +&cpu0 {
> +	cpu-supply = <&reg_dcdc2>;
> +};
> +
> +&ehci1 {
> +	status = "okay";
> +};
> +
> +&i2c3 {
> +	pinctrl-0 = <&i2c3_ph_pins>;
> +	pinctrl-names = "default";
> +

No empty line here, please.

> +	status = "okay";
> +
> +	rtc@51 {
> +		compatible = "haoyu,hym8563";
> +		reg = <0x51>;
> +		#clock-cells = <0>;
> +	};
> +};
> +
> +&mmc0 {
> +	bus-width = <4>;
> +	cd-gpios = <&pio 5 6 GPIO_ACTIVE_LOW>; /* PF6 */
> +	disable-wp;
> +	vmmc-supply = <&reg_dcdc1>;
> +

same here, drop the empty line

> +	status = "okay";
> +};
> +
> +&mmc2 {
> +	bus-width = <8>;
> +	cap-mmc-hw-reset;
> +	mmc-ddr-1_8v;
> +	mmc-hs200-1_8v;
> +	non-removable;
> +	vmmc-supply = <&reg_dcdc1>;
> +	vqmmc-supply = <&reg_eldo1>;
> +

... and here

> +	status = "okay";
> +};
> +
> +&ohci1 {
> +	status = "okay";
> +};
> +
> +&pio {
> +	vcc-pb-supply = <&reg_dcdc1>;
> +	vcc-pc-supply = <&reg_eldo1>;
> +	vcc-pd-supply = <&reg_dcdc1>;
> +	vcc-pe-supply = <&reg_dldo2>;
> +	vcc-pf-supply = <&reg_dcdc1>;
> +	vcc-pg-supply = <&reg_dldo1>;
> +	vcc-ph-supply = <&reg_dcdc1>;
> +};
> +
> +&r_i2c0 {
> +	status = "okay";
> +
> +	axp803: pmic@34 {
> +		compatible = "x-powers,axp803";
> +		reg = <0x34>;
> +		interrupt-parent = <&r_intc>;
> +		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
> +#include "axp803.dtsi"
> +
> +&reg_aldo1 {
> +	/* AVCC, PLL and DRAM 1.8V */
> +	regulator-always-on;
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pll-avcc";
> +};
> +
> +/* ALDO2 is for LPDDR and not used with the DDR3 on this board */
> +
> +&reg_aldo3 {
> +	/*
> +	 * Supply of the PL pin bank. It is not given to r_pio as
> +	 * vcc-pl-supply: the PMIC is reached through PL0/PL1, so r_pio and
> +	 * the PMIC would each wait for the other and the boot stops.
> +	 */

Drop the long comment, if you want, you can use a comment in the r_pio 
to show the supply line that should be there.

> +	regulator-always-on;
> +	regulator-min-microvolt = <3300000>;
> +	regulator-max-microvolt = <3300000>;
> +	regulator-name = "vcc-pl";
> +};
> +
> +&reg_dcdc1 {
> +	/* SoC I/O, USB analog, eMMC and SD card */
> +	regulator-always-on;
> +	regulator-min-microvolt = <3300000>;
> +	regulator-max-microvolt = <3300000>;
> +	regulator-name = "vcc-3v3";
> +};
> +
> +&reg_dcdc2 {
> +	regulator-always-on;
> +	regulator-min-microvolt = <810000>;
> +	regulator-max-microvolt = <1200000>;
> +	regulator-name = "vdd-cpux";
> +};
> +
> +/* DCDC3 runs in dual phase with DCDC2 for VDD-CPUX and has no node */
> +
> +&reg_dcdc4 {
> +	/* VDD-SYS, also used as VDD-USB */
> +	regulator-always-on;
> +	regulator-min-microvolt = <950000>;
> +	regulator-max-microvolt = <950000>;
> +	regulator-name = "vdd-sys";
> +};
> +
> +&reg_dcdc5 {
> +	/* DDR3 */
> +	regulator-always-on;
> +	regulator-min-microvolt = <1500000>;
> +	regulator-max-microvolt = <1500000>;
> +	regulator-name = "vcc-dram";
> +};
> +
> +/* DCDC6 is not connected */
> +&reg_dcdc6 {
> +	status = "disabled";
> +};
> +
> +&reg_dldo1 {
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pg";
> +};
> +
> +&reg_dldo2 {
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pe";
> +};
> +
> +&reg_eldo1 {
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pc";
> +};
> +
> +&reg_fldo1 {
> +	/* VDD-CPUS */
> +	regulator-always-on;
> +	regulator-min-microvolt = <900000>;
> +	regulator-max-microvolt = <900000>;
> +	regulator-name = "vdd-cpus";
> +};
> +
> +&uart0 {
> +	pinctrl-0 = <&uart0_pb_pins>;
> +	pinctrl-names = "default";
> +
> +	status = "okay";
> +};
> +
> +&usb_power_supply {
> +	status = "okay";
> +};
> +
> +&usbphy {
> +	usb1_vbus-supply = <&reg_usb1_vbus>;
> +
> +	status = "okay";
> +};
> 

