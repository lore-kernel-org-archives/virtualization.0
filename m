Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153223;
	b=EJHa1KrNJ6Ec3rzVcLZQ7nDEu93f34adNpmeGEuVND3ZiC9rHhnTdjnRYsUWHTnoM/Yg
	 Yc9JcLCGGfifPbLT01SorrjTVLpIS1tRvcwEcTeFkEfGiFmaKLijrAukk3MZRKll4Cd9p
	 SiPiPUDLwvXDfU89xe8aZEFZjLIgkj3OyFqTswj+RweYrPoQldwLGly3n/kXcfr+al7iL
	 l2E1utvOjY8EIPvwaPvKQhxT09cmsYyWKRwNg/LUxnAzEvkOuDQ/3OzfA2DB3/iPX/5RD
	 ffBloemm3zUM8ku3J+m39ub1mSY3MSLAEeOc1+9zhDVmpl4p0UilBcQYqnrOpe1gNAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153223;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6kX4d4xlt1UJWAGnpx4qOW3E5yc9tVeV7B84LHbCsVw=;
	b=Rk4m469dxRhxfC/fFBNQ8YZqvoeARh9HNM0HDT7k2a2CbkxHvMs5IQ/VJSI2/OMT8sTd
	 Ds/4dwg18W5Yo6nljibD2nL+Jh22+xyqz8vOQdts99Wws5t63sP2ppm52SJ+5WJUbXvNo
	 kqCq4/rWiWuOS16/xgUf2ors7ZqUX9tUGNrv0ZXlm2mJFU7+NWQPVG4qBcjIu9+5PLnsJ
	 o2uwsgdywnDP2GPyUm1XhAuyOjOfJLpoFvb8h+kv+QCEhkCWtzH/rG1qknoB/w6dCFuvj
	 nxbC06nFFpue8NJ+WJS1iUrjpC1zTs4bZL9C4vn3AfM0CyZD10X/d9shFHg8b0vuExg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=iGBAeCnC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.81
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013081.outbound.protection.outlook.com [52.103.35.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDB4606A31F
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 23:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BDB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=iGBAeCnC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpgzmaYMK/xq7PrktIguhgEgoFVwKT1/L82tFrWwoZYUzM99QBQ+rQMrpJhPl9RlkdnoFKSphN/glbWrUqtJ+yYjNBrhErBRUfVFxn4fkxoa4Ik+720FjRyWM0DzlwSYUX9d3WvEAH28FMy+TMJjeY+mloQgtN2RR4mvNK9AzSPhSBFwlFTckWQZmLHKHnqWWQEdKbSs1ioD3CjFD94WwV8Iq63FIo+8aKQPLxZPAaSY4spZDNHD0vxRrAgYcojpJnZjHk0ZRbe/E5fGF5wqgA8mAhUdKEa1REPQXdZlETVuC7Lu27OrkELVxOSc8hBrSjDrqix0dGlJZoMTavoVXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6kX4d4xlt1UJWAGnpx4qOW3E5yc9tVeV7B84LHbCsVw=;
 b=Ft+qsDwLqVQbs6fX4GQ0k9JAI9xfEZcJ9xs2JUAlPJN+ZpBT7aSvCoybR8ba/Cg0RrR0qy/f1lnAdxb3/DR0NTqtKI6FvBZwJ+7OzYN+HUYJw5egZAVW2JrHksqFfEesPffQ1rmlXsAj8WRCnRWiC6eLtoWrxw6fTZhv3lGI9kLlF28lrtBMX+NptaNR9NMJYdcjFUozq0PZtoM45wOo2MD+IBaJKs3HC9UQhY8BBPIXxrtSJGtT8gE2lrjnPLjFQUhmPRi9kusuNYpYjZbgaCLFPWPd3SJdQdObkxdZZold03Kfx4eh/Ob9ZfLd2uE/RJsHQbJ4Jq2hMijmT9Q/fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6kX4d4xlt1UJWAGnpx4qOW3E5yc9tVeV7B84LHbCsVw=;
 b=iGBAeCnC3UWFsvTTSerTfhDDUt+Wk+FU06DEsRku+OnUq0eUbfokKxkurYSK/2U+0gxKTEyzL/uVq9wEO5ayk86EqY9gFxrUChGz+0AWwRXXwRqxMrt3zZRRwb+U/OMOiVmh2/TCzYjGwKW8/qWSAkXsHByUMgmajnjTLR70Ei7GVNlEy35+kYS1XPlxkbqyaV3q+tUnJggkZaTTIH9nhqTWzFTKD8tbfmfEtjabuJQ/i2Coo9xI7sKRO2+zQPDKJ7nr2H2m4yKM7a3b1NgzyrINRoD/TB/N3S09l1LJSaU5G/cAjjg7iPy0XZ4g4eYtvlH75c3OEOH72VluTwsBow==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by GVXP194MB435274.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec
 2026 23:00:18 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 23:00:18 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Steffen Trumtrar <s.trumtrar@pengutronix.de>
CC: "Michael S. Tsirkin" <mst@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran
	<richardcochran@gmail.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"eperezma@redhat.com" <eperezma@redhat.com>, Jason Wang
	<jasowangio@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Simon
 Horman <horms@kernel.org>, Kory Maincent <kory.maincent@bootlin.com>, Liang
 Chen <liangchen.linux@gmail.com>, Heng Qi <hengqi@linux.alibaba.com>,
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "kernel@pengutronix.de" <kernel@pengutronix.de>
Subject: Re: [PATCH net-next v5 2/9] virtio-net: zero the whole tx header
Thread-Topic: [PATCH net-next v5 2/9] virtio-net: zero the whole tx header
Thread-Index: AQHdk/qL0bm8myqdQEKat64rx/ztEA==
Date: Thu, 24 Dec 2026 23:00:18 +0000
Message-ID:
 <DU4P194MB297110AF7D7922F68E0BB16BA726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <20261112-v6-7-topic-virtio-net-ptp-v5-0-7ab67b572f4f@pengutronix.de>
 <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>
In-Reply-To:
 <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|GVXP194MB435274:EE_
x-ms-publictraffictype: Email
client-request-id: 3e197864-92c1-4741-8213-16f6933a91dc
request-id: a084f107-c6a6-47af-b1ea-08df6211ae1e
x-ms-office365-filtering-correlation-id: a084f107-c6a6-47af-b1ea-08df6211ae1e
x-ms-exchange-slblob-mailprops:
 ScCmN3RHayHq8QFbWW6Ra03gxaeZK6u4vzzHALbm1jjXaWq3ASBPVHyazTfeJP2/fzzq3SyP75WjbGgDYBZuFK5Zfqm4M1GHcArY1yJXiiX2RzzbywKmyfa8oj8rD+Uf66/eMdJgPm58A1en6okh+9cMF3woCZOSaMmBUbnepBF5vqyHCaiDMhkSZ2VtoVWbCEgBSK3TbDk9c4PjEPdfIHWGvBAwAMZ+XPUYeyAGAULWnR0g4DiH+xDDfaYgkIS4hAvuI6QpSFg8BbSZZkQ7gZaRyjCgw6FOCE3jF/wOXmuM6npVAHnZyd8hnaKHjT1Vdx4a4kGhEvGRhL94Ib+eTw5ZoGXiX6mlqWNxZfpkWhNVqZAjJAJorDum2nEjiPFcG5mzU48wgQKm7NGRFc2bcRLboInO/CQi2QdPmG7uKm4KNg04/cCisljfSvnImbJobEcHsVCpaAj/UrTEoPqqoBSUq/SB4KWOJHxowOmeEp+rG/ZAEsAkgqp5F92B9Cgc6hdjqYWTBrC7Zxn5AsCE5zcD1O2iQP8eACMwKdaqTrv3optc+yF+vna84QUqKPFCGAMzH+Pzk2qR5aONCv9/Q+DSlCJH2FomZS8enrpLOKnLN+V7fN5j5Ur9ooRWJPNBgapnQenkMniIxZq+uG74z+RwBoobIwuvMFy71nlOa5J1jNGKvS54TBUIPKtBcWVL40eRc2tRmxqdZmaXgdYGB8yM9O/D+Cz9pGwfp8dm/kA=
x-microsoft-antispam:
 BCL:0;ARA:14566002|8060799015|19110799012|261223233016899003|8062599012|15080799012|37011999003|22091999003|55001999006|24121999003|25031999004|24021099003|31061999003|38102599003|25010399006|4140399003|440099028|3412199025|102099032|52005399003|40105399003|41105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?NGFUVFh6ZjArVmRQOElFV3hyUHREeUhsNTFRRDk5NXo0Mll0TTRicmlRS1NV?=
 =?utf-8?B?RTFCU05kUEk1N0dpQ1I1YzZkRWJZSC85SlZWS21kMklaZVdTQk11dm9WSlFj?=
 =?utf-8?B?bDRHNjk5b3hwOXNkbDkvMmM3VlJ0MlNSZXFqNWZ3b1FmbDRndDl0UVRBYmRv?=
 =?utf-8?B?OEdOMWVTNzhqSUZjeUFHakpKTWJpR3RoYmNzR09ySDdqVEw5Y1U5aTQ5dzJW?=
 =?utf-8?B?amlDSVBwVFhaMFRPNHczY3pLRVRmQWpoYU1UZ2NBMHM5dUVFRTNybDdPMldP?=
 =?utf-8?B?MEZJU0Y1dnpWSlpzMU9SU1Q3MGgzR1hzMDlGWVptaitLV1dFQWZSZEg4MDVE?=
 =?utf-8?B?eFZVbVB4cllnQ2ZyMUViNmtqYkFMR1c3b3hqWGhMRloveXNhclpOMFoyM3RI?=
 =?utf-8?B?WUp3dnFKNWtFeUQ2cHd0N3c4OUJwdWt6NTlHZkZxZnRHNU5Vb2dwOWc0UElB?=
 =?utf-8?B?NEpIMWZ0Vjd6ZmJDMTNrdk5ibjRjanliNyswRjBEa2N0c1p5SEF0UnNLRFlB?=
 =?utf-8?B?OHp5QUp1TThpQzFtSTdxVThNanp6V1NzdTlqbXlaUkM4VDA3MjFES0hGYWd2?=
 =?utf-8?B?akxTbzI1aGZ6c0dtbDJ6SFg3M2JXYkFlMm52TndwanB1TWxIYVVhK1dJUmw2?=
 =?utf-8?B?ZkQ3ZkI5SE9iV0pIdlROK1BiaUN6TkpkZFlZbU1RZGcrdjZTdDNuSlNwWUR0?=
 =?utf-8?B?elFKRFVROFNFR1RKT280WldMSUlsWFg3R3pLZU9mWFRSOUFqRWd4ckc5N1dO?=
 =?utf-8?B?QlVYWEdpaFlvOWh0MVZza0F2d0FmeWFBN1JERFo3TmF0bSsxT2ZScE5ORVN5?=
 =?utf-8?B?VlhKSFBwbTdzNWdPQURHMkZ6OTM1VjdXN25TL2VzV1lvSzI2NXFtR245UzRS?=
 =?utf-8?B?K05GM1ZOdXNtOVRHNGhMOHZTbHhzRXBtQk9rV2ZFZUdHaG9CNm16UlFUVS8x?=
 =?utf-8?B?YXRlK2N5elVEQVVvMk1VVkJSRWpKaTRwRVM1L1ExUFhsWkhWTys2ZWMzMVVm?=
 =?utf-8?B?Z0FKMEs1aVZILzdpNHV5VkhFdHpTVHM5S1FvWDBaZyttMVl0VndrZDNOZFhK?=
 =?utf-8?B?YzlDSzVRYW0zZHljR1YxZ3NvR1l3VVVKRGM3eUcxMnR6WmNNS28xTmRHRHpQ?=
 =?utf-8?B?VDU3VkJCTGVJUGp5QmcxRDdhWVN6UExTWmsrTHowVzdieTg2YkFJenpnN2t2?=
 =?utf-8?B?RmtMTUxTRTg5MEEwRzRsQTFyMnc5N0FEQ09SaC9nNUtQL2dpbEFCbFFZOTVU?=
 =?utf-8?B?bTU0UGFGV1B3L1phQU5DMHkvaDZabHNhQVZMUFVJVCtxNmswdFhydG5uL3lZ?=
 =?utf-8?B?M3c1SDlRRGJkelNlelJqRTMwK1dGem01b1ZKMXpCUGVmUzRFbTBNSzQ3aGEv?=
 =?utf-8?B?T2h1d2svbUljZlpWQUhUakVsRmp1aTU2OFF6Q1l3emJldHM0VG1XdGlqNmhl?=
 =?utf-8?B?SzZoK0JSaXpEdkpSMWpPQWRTWDQ0cGJJOFphQVprbStvdzZrSG53bGk0UEEy?=
 =?utf-8?B?dHkremRlcXlibnp3OFpUT29oc0FZZkhWSUtyQkljSTVpY3k1OGhtbGQwTmhP?=
 =?utf-8?B?bzg0QT09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UGw3SVJWSlJScE03VXVxT3NyWXhqaWx5T0N3RHdPSE9RQkVNY1ZGb1YvUkE4?=
 =?utf-8?B?ZFJiT05iNWxhQUFvb3NaWjNLNUtaaHRxaFFJNENmV0NaZzNGSnNKdENUMTRa?=
 =?utf-8?B?VklKc1dDZ2dabEhFNy9rdGRBVy95SUVPS3doWHNuTURERmZrTUZDR3FQU2Y4?=
 =?utf-8?B?aUV1S2ZoeFhQZ1FqSnpTWHNhM0pNbWd2ZHl5UFRvLzZTRlU3b3B1Z1BhckNa?=
 =?utf-8?B?WVlvQ29zZncyZUpSRXRwcDdXaHpsNnBJY2s0UVlnZDRKa2lQc0VqQkRWTXE2?=
 =?utf-8?B?T0JDaTVlanlvRTlRbkdRSkpzc1dheG1hMTBNU1ZBVmJVSGNnUWd3Q05qT2tq?=
 =?utf-8?B?cWhFSmpLcjN0UHFRaW0xZkY1ZnB6anZETHJENmlMeUhPdERudm9mYkJhdVdq?=
 =?utf-8?B?MGY0MmtFMnlNMVMwYXNBc3RUT0pHaldlTmJhSzB1Z2djS3U3ZnZWZGpXMVBB?=
 =?utf-8?B?YU9YZ2VUb3VLODZVdzd6UFJwaklRa2VDa2xoN0dSVEJNUGpIR0p5b1pDaEt0?=
 =?utf-8?B?Qyt6azlxOThvZ21nUlZvcGlhSTVqbGVlWmJoVzZ4NVR4c0FJN3MrK2NOVEZE?=
 =?utf-8?B?ZTFjU2ozaUl4dFBodmdXTUUycktxcGluS2RBQzBhUHJCSVZ1dkx6MkxiU1E2?=
 =?utf-8?B?SkhwTU03RU9YWUpIckRCdVZSSndFcmZPbjRwekdyL1RPaU9tc09PNmkvbDBJ?=
 =?utf-8?B?ZFppNWlraHRoYyt2ZTZEVHQ2b2pId3h5ZkhBNktPU0dsWFY5bS9ubXdaMHZ2?=
 =?utf-8?B?cHZmYUxiREM1UzJBNWc4OTd3bUNlSkZkZXFnSXpuazRCdzMzaUlYaWtBTXZn?=
 =?utf-8?B?VlZKNkk5dGl5L1l6N1dWU2VTczMxWFlWYTJOa3FQOUtOcTJNWWczVEwxRXNt?=
 =?utf-8?B?aHlwZlplSVNQYkFuYm5vMStsVnljUGpmUjdOeFpXaVg2RXg5MTkyWW4vejZB?=
 =?utf-8?B?Y1dVK0NTNEJXMlVEUkZiU09PRGIyNTVaRlNqQXA4SEpJWUo2NmQwdTM5Nzlq?=
 =?utf-8?B?dFo1MExubndOSDVsRUtoTFhUZTFJOFVyTmNIT2p0RlBmaGNEZmdmdHJSSnQ0?=
 =?utf-8?B?anF0RlVYTlJtelZJd1NZdXU2N2kzUS8rNkRHdnZLRHMxbzRCQlJkeVVmZGsr?=
 =?utf-8?B?NDk0N1RPMHFGMk9TNkFnTjVtZGFLY1lPRmpoVXBCeTVnaW9aTjdIdE14U29n?=
 =?utf-8?B?SjdmdUxWVFNheGQyZmdldnp2RXVHaGN5NlhrdEpoMjdLeEQwMWprV05MNDJ3?=
 =?utf-8?B?d1RCTSthc2QrT2pjZllzQkNNUE5qK0wzUGg5OXBlSDh4bGxkNU5zcnpWQUQx?=
 =?utf-8?B?ZTQwUE91Z2h2eFdwaEhiU2I5ZHFGa0V6SnUzVHBNSkZMaU82RGFwbVpSVlVW?=
 =?utf-8?B?WVRZc1p1NWdGcW5WMWpDY3pFMHQrNE45R0JOaDRNNGdtTHZzZmorTkV2WkNl?=
 =?utf-8?B?QTN6VkFVWHJ1MWpUU3hCeGpWTDRmM1Yvelk2QnlFN1VPa1Qwb0diWDdCekNR?=
 =?utf-8?B?dnpPc1l2ak1yQ2ZLOXpOaTFQOWxMWXlyQXJ2N0hOWUJXWjJMUXEvSi9NVnRT?=
 =?utf-8?B?cXJBK1RtTDRuZHBqczA0R1ExRWN5ZnlJb1lpOG1QcUlLM3ZXalpyekFwSGRL?=
 =?utf-8?B?TGhYbjQwa1l0Wm8rdmN3MXltVDBxMmZXUUlRSzRxRDRvWnY1QVdmWUZid1B1?=
 =?utf-8?B?Q3NjLzRBT09IYXFOdk02Tk0rbC9SSithdldzalJub2kxZmFMUVB5M0ZWTm9O?=
 =?utf-8?B?MXZ5NXZJV0ZOL09FbXlHdXRvNFJaclE0c00zcHhNK2xWdmlGMWNwWk5OWkNj?=
 =?utf-8?B?ZW9hRURtZHkzVnhLSkEzRzY1UnZnSUtPWmNOdHFmeDRiblVyQ29oU3VURXRC?=
 =?utf-8?Q?uBFG0V1l2Rd/f?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F642EDAD9DDF8A4095ACFA789E2613AA@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: a084f107-c6a6-47af-b1ea-08df6211ae1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 23:00:18.4996
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP194MB435274

T24gVGh1LCAxMiBOb3YgMjAyNiAxMjoxOTozNCArMDEwMCwgU3RlZmZlbiBUcnVtdHJhciB3cm90
ZToNCj4gV2l0aCBhIGxhcmdlciBuZWdvdGlhdGVkIGhlYWRlciB0aGUgcmVtYWluaW5nIGJ5dGVz
IGdvIHRvIHRoZSBkZXZpY2UNCj4gYXMgdGhleSB3ZXJlIGluIHNrYi0+Y2Igb3IgdGhlIGhlYWRy
b29tOg0KDQpJIGhpdCB0aGUgc2FtZSBidWcgd2l0aCBLTVNBTiBhbmQgdGVzdGVkIHlvdXIgcGF0
Y2ggb24gbWFpbmxpbmUNCjgyYjJhMmVlYmNkZS4gVGhlIGd1ZXN0IGhhcyBhIHZpcnRpby1uZXQg
ZGV2aWNlIHdpdGggVURQIHR1bm5lbCBHU08sIHNvDQp0aGUgaGVhZGVyIGlzIDI0IGJ5dGVzLiAz
MDAgU1lOcyB0byBhIGNsb3NlZCBwb3J0IG1ha2UgaXQgc2VuZCBhIFJTVCBmb3INCmVhY2ggb25l
LiBTYW1lIHJlc3VsdCBpbiB0d28gcnVuczoNCg0KICAgICAgICAgICAgICAgcGFja2V0cyBzZW50
ICAgS01TQU4gcmVwb3J0cyBpbiB2cmluZ19tYXBfb25lX3NnKCkNCiAgdW5wYXRjaGVkICAgICAg
ICAgMzA0ICAgICAgICAgICAgICAgICAzMDQNCiAgd2l0aCAyLzkgICAgICAgICAgMzA0ICAgICAg
ICAgICAgICAgICAgIDANCg0KICBCVUc6IEtNU0FOOiB1bmluaXQtdmFsdWUgaW4gdnJpbmdfbWFw
X29uZV9zZysweDMxYy8weDU3MA0KICBCeXRlcyAxMi0yMyBvZiA3OCBhcmUgdW5pbml0aWFsaXpl
ZA0KDQpJIGRpZCBub3QgdGVzdCB0aGUgMTIgYW5kIDIwIGJ5dGUgaGVhZGVycy4NCg0KVGhlIGJ1
ZyBpcyBhbHNvIGluIHRoZSBzdGFibGUgdHJlZXMuIENvdWxkIHlvdSBzZW5kIHRoaXMgcGF0Y2gg
dG8gbmV0IG9uDQppdHMgb3duLCB3aXRob3V0IHdhaXRpbmcgZm9yIHRoZSB0aW1lc3RhbXAgc2Vy
aWVzPyBUaGVzZSBjb21taXRzIGFkZGVkDQp0aGUgbG9uZ2VyIGhlYWRlcnM6DQoNCkZpeGVzOiA5
MWY0MWYwMWQyMTkgKCJkcml2ZXJzL25ldC92aXJ0aW9fbmV0OiBBZGRlZCBSU1MgaGFzaCByZXBv
cnQuIikNCkZpeGVzOiA1NmEwNmJkNDBmYWIgKCJ2aXJ0aW9fbmV0OiBlbmFibGUgZ3NvIG92ZXIg
VURQIHR1bm5lbCBzdXBwb3J0LiIpDQoNClRlc3RlZC1ieTogSmFtZXMgU2F3eWVyIDxqYW1lc0Bq
YW1lc3Nhd3llci5jby51az4NCg0KVGhlIHRlc3QgYW5kIHRoaXMgbWFpbCB3ZXJlIHByZXBhcmVk
IHdpdGggQUkgYXNzaXN0YW5jZSAoQ2xhdWRlKS4NCg0KSmFtZXMNCg==
