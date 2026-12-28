Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459390;
	b=UyJ3cNUSDS7KgB54uU77DMLSlgKv2EZgqCWb3n2OafDNg4nkFEDQ4YbUY5sVfam5e3MF
	 bmQw8UOsdv8NWJsuW+r4vwlMWrtzSrNRQWd/Gez4VWvX25GeeLdCVGnV3Ldbp6ajRXPRu
	 zbxCYhyQwgDDEN5y4h2pc76F7UbqwI6sNy937d11KRkVCBIn/Po5pukhcVjvrEE6DEeWn
	 Whlji8D2dVRrlFj/JuM3DVPaieBsSz2Jd3xoeoOWGOjEjT81UxHGNj5E7e1CZ7cXO5gcI
	 ww4q9BmXc22wgya2mlQ6bmLaxncfdQHYlmtBEPp6MGmbIdEy1uaqcgcds5K0Lcjd+UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459390;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aHQY8/e13u7xz4ScahgggU1wFdFNvmxEFiQjBNGzChM=;
	b=DHAoUtMM3arX17QkKZXMVbsUpF48/+Gv/oFBlLYLWsd/o1Bme3srPsR010fYw+bixW0e
	 RrnG8VghFJuuI9YRe51xM6IrGq485t0yo7GQ7KgWCmLFn5HfhprZrTpcpGi1x5uqlRCox
	 aycaZQqd3gKMJERAMkitSGSEjbVHUsN7DeDVBplmdSrmATIA0mcwMmxr4vxS24TON6T+A
	 7p/nXeXo+P/5xPZIpuSE6u6HD4th2+V8Z6xyLiA65kqpOWYbYGKTiZkzmFN1k+94b4vxk
	 fMv+3BbVPlpuUiVyjRdA515nku2C7p7+FXjZ4xkl/10Ph3JEUaiPyeESWO2hvksWz7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L0aQdsQt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.27
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010027.outbound.protection.outlook.com [40.93.198.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298EA606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 12:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L0aQdsQt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xsvqtJ17aAZYB3KdwanpGrtazCE1pVZvhx/ktFNtTJhz/89svJUaGLW6gs+he4ZoLpUoLbsG4uH2mpqTbgfgpIEqmcBoP3hMYha2P+yHP6uNWjR6aO53RLWykbQE93c4bVfoYZsa9od8nnFFP8wooKeLyTi1k05XM/C5rlkiGBooohTgYBeboWTFmFAw0Tr8OQKqw9Rn/Kc92ysgcmlp+8oocPKGlI0T31dlwrWXKAVSpx/GMXo0xI6AvAEdMC4ImX8gC3lCXRmD20beGH2kl5AAhkJ9ZxdVqrQghVqhh/p5q2GAMK7ncqc8VpNS7EJlbwVBhO6jdvwc6MJp3tHv/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aHQY8/e13u7xz4ScahgggU1wFdFNvmxEFiQjBNGzChM=;
 b=u12MBTBhyPoXsD2IfgQUdMb133m/jIBd/fcLTFN/E34WbtjhOimrW+exvx/lBeGP5pbNM3nzNVdDR2051v8CFhdMgg9aiFn4iEL+S77N1tX2dVHEdXjYO9cPZ1bhjEBR9uZb71wqjbiVpV7vfql3dfRRCYYobNiMA8KAwxZ5LVzEtCPezH1v+iVBTkk+21LCqfAqXIx8Qlo09+sbPLCJ4fiLBqBPyBM8ibLbTbzCnDwlMmIl7Dyn5Xv81RNXoVYfZ1TO+me1nbDvRXrU0Dkbj+IlX7L4FRp2dKebf5Qs9VcN52N87uU1Ci7OVlGdYbaF8SZWPZPqfOx8hAgvW+P7eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aHQY8/e13u7xz4ScahgggU1wFdFNvmxEFiQjBNGzChM=;
 b=L0aQdsQtMuzrZRR4RAyb3cIeqJy6k9DEAOkjwKLB/j3EUNpRR9g/4ozkxkj8IGCBQWqIZd5MJr/7aD08CcG8L8UAoWe2jD2wnpmLktkAUcwrMdyFW89Gg8T4TZypIIyfi/yF0Irgk5itnwbkZ77LjVPkD7z+TUvFguBARlVFpH+tFas99y7pxy+0UvEdN8W9fN5Y9nezJSEBSlWOnpydpM5qm+DDbTmyJvrh9sTN+/NjYWdSFQrNx6X33m0uCcOrNCBT8/gJbkjRZ8tTIkNQX9wYgTp3UA+A65rYQuYR5zgdDpYtTMAQUaquh+InZHiY+m/uKlPArjmpRk8AD4sExA==
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by CY8PR12MB7513.namprd12.prod.outlook.com (2603:10b6:930:91::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:03:07 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:03:06 +0000
From: Shahar Shitrit <shshitrit@nvidia.com>
To: Stjepan Poljak <stjepan.poljak@gmail.com>
CC: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowang@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, =?utf-8?B?RXVnZW5pbyBQw6lyZXo=?=
	<eperezma@redhat.com>, "virtualization@lists.linux.dev"
	<virtualization@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only under
 its lock
Thread-Topic: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only
 under its lock
Thread-Index: AQHdkiqE2Cfi66UD90aOTTe1ANJjHrdvFcAAgANLhvA=
Date: Mon, 28 Dec 2026 12:03:06 +0000
Message-ID:
 <BL0PR12MB55057372AEE9B0438AEE893BDA22A@BL0PR12MB5505.namprd12.prod.outlook.com>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261222153907.3967572-3-shshitrit@nvidia.com>
 <20261226094329.1977541-1-stjepan.poljak@gmail.com>
In-Reply-To: <20261226094329.1977541-1-stjepan.poljak@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL0PR12MB5505:EE_|CY8PR12MB7513:EE_
x-ms-office365-filtering-correlation-id: 627ca768-316c-47ca-48fc-08df64da8897
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|6133799003|38070700021|18002099003|22082099003|261102123227099003|261026121527099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 p4FFtSy0qYbDY6AXeBq7hmdIP60+2RkfN2yLYptxg2m0piJkQzChyFONNp5FKMfKe1gu0RZUNLI9sJ+VdMPX14/WRCwSZ7z2edaUIDso822/QaAnlu1Map0nfFAQ6dnmiNjeSlXwSbaCSCiCrIokvUx1tU2+FnWUSIMfeKimykkPShqX2xFOZnfeE1i5OuRXvYwnfprNAR7zY8RS6fMl4WaLIKdbgYG3z0CqCYPZZhArdxuJs5G+NEB+eTKO+MjknffT0Q8Usc9ZTfFUY5+JFRDjRoW8DS3NC6B0ArMQDiOI8qG1c2LnrH7+x3t/pMzbgYXjcNvYMrQFR5jcnUCiOmZNSDQ4Wrxj+DA//LnBQ/s1Xp6hRM18JaZ1HPvq4uvrIxfeHgCSlnVi6mm9KTiHoBEloRnC/2nmWK2tbbqKP2NGjMMwrQk3+fh7nhjE/sUJq5eB3fL32nD0IuKeoW1lXR5h47UaLSMHVzhHwGzXQeGPIoYg8DQOlEukzGFpcNeY2XjAXskR6GokrT3pNrkVQk365jboa52rodFQUJ3Q+Lt9GA3Kf6CLXoYpmqPyKuedzo5kKjLKPObwYQc2Sqn00RZ3DDOQidlPnM0OWXXWhcKCWzR9xHv95gg1Ydr+B7GtZL4na3zgjHem9pvMTON28dgG919UTwfFj66JN7wEQRoVyo8YxkAcfEYjzM4mdWKtrvFLFLPPRo+Kee5t53ooS5lBUZCQuJ0d4jfcCUcAVGA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?T0duZnA5cTlacTZLb08ybCtLRUprTUhDMEtNZjNRbHdiSmhhNHczeDFuN2Qx?=
 =?utf-8?B?ZGpjeHV5N1hqWDJSWUpsQ1ZjcFlEU016WHRlL2d6TDJxTzA4a01VWkhKUS9h?=
 =?utf-8?B?N3F3Z0RQNEJjeVNVREUxNzZwZVo1UGp1MXR2Y3M3LzFMMk9hMVVsOUtMSjYw?=
 =?utf-8?B?RVltK0hWanFBVzlVSGlZNmVEL3J4WVJqTk5pcGpJais4czdoVlB3dXErWmJp?=
 =?utf-8?B?OStvSVVNTW0yOG9DVjV2TENGRTJCVndlSjF0UW5qSHlTQnlpY1pLREUxNzAx?=
 =?utf-8?B?WmxjTEtON3hVcTA1bTZZeGlIRVdUZzloNzZrakg1ZjB1a3d4a0lMQk4zSWlW?=
 =?utf-8?B?dURVQjFuYmRLYmlWN0hBa3h3SFEvUURvUkQxdzNHN0djTm1wZXd5bld1UDVs?=
 =?utf-8?B?SmlveGI4M2x6NVFCQ2xWZDNDcjdUcThBRVFXdmVMUkN5Y1U4d1l0ZW1GK2hT?=
 =?utf-8?B?b2JCS0NtdkM1UzJrb0lYbS91bHBIYStQZStPbE01aEhDRk52SXNmMEYzeXNN?=
 =?utf-8?B?YXd6cVdNRDBLeGZneGhHQ2JrRlFVOHhLdlFIYzcrTElycERPeko4R0M2ZE9j?=
 =?utf-8?B?WE42VkU1N1BreFU2VEhXaC9YeTFSVWI3K2grdXBNUU9lVzVyV3luWHB4aVhK?=
 =?utf-8?B?dHVITlBhK0RpNVNHQlQ5WGdtYlRBMXVJdTIweVVnRkdwNjZaVmJSajZGQnQ2?=
 =?utf-8?B?dzZjSUxMSk1WVU5jRXBwbnZld2M5T01SSGJxMVE3S0c2UThnbHN0QStEM1Ew?=
 =?utf-8?B?SmFMTlZrR2QveUtFTy9kVUxmTkpMR0dZVExSMllFTlBtWnVqYW0zRVBRRWpU?=
 =?utf-8?B?UGZ3OHZKMXhPUVcrWnIveVRpdEJZdyttc0ZqTXhjS05YM3FYZFc4cm40K1J0?=
 =?utf-8?B?WXpCTVhYRzcrZnNKRGFTbDZCenViOFR4QTZ3UGxNNVhwUHVjMGl2b0Y4cERQ?=
 =?utf-8?B?WGtlSWQ5dkszdCtaekxzaTBXc0dnYTZvTmJicDRpUkdPNFM2ejRNZFZFdUUz?=
 =?utf-8?B?SXprNXpuVEZUTXVuSEY0R2RvR1M1NHphQUd3Q3RPVnJKK05VR1J5QVB0WmZS?=
 =?utf-8?B?VU1tN0FINEl0dkNOYXJDbmU2VE9QeE1yaHZhalRSODRBMWRNVFFQbVVpbVJk?=
 =?utf-8?B?NTRQMWpDWWJuWHc1UXM4QlVhSUNKcml4M2RBVFlVUXA5b1E4SlNVNGsyRExJ?=
 =?utf-8?B?YnA4dVFQY1N2N0l3R1RmSXFTZUxub1ZmQUlRY2VhWnQ4NmNqeGN4OWdrU1No?=
 =?utf-8?B?em5YWHR0dlFxYTNXOE1xRk4rK29EaWM4TzRqMnZGeXFmemU4L0VTbDIxTUd0?=
 =?utf-8?B?Z0ZJL1IvQzMxQ2pNSXUzMTAzUWNWVXVidjB3SkoyMHlFaWpSbmxQUEhLNisw?=
 =?utf-8?B?NWVmUi9zTHAwZWFGSEpWTU1tZzJ4ckZUYVFOYUdLR1dlNnNWNTA0dkoydzd1?=
 =?utf-8?B?eXgvb1BtNEUrOTRqd1k2SmVRU29LV1lvSGZCbDBIOFJ2QlNEc2FxNlMwNmM1?=
 =?utf-8?B?Y3RtK0NEWVNOMUkyN2piYk5xVFlTLzdWb0oxbmNVOFZGMFFrS2YzTmtPMkVk?=
 =?utf-8?B?Y0Zkd0FuRE55TjZaYTBrWGlWTVFoV2FGemp1V1NUckdJRXNIeitGeTJucWhJ?=
 =?utf-8?B?azQ4bWtxTExRY2VOZksrQ1hTZWxpbFVGNjFnSkV6WTVrYnVjUm1GVFpQQ2lo?=
 =?utf-8?B?NXVHQ1g4TnRJc1Y2Qk1Na2FLMmRBWUxiUkc0YnQvS2VJWE5FcmhLbTRHd2dX?=
 =?utf-8?B?NUQxYzE4UW9OV2FmdGErOEFzZTd2TG1sMUpWNDRDNXRCdWNVNmxFb2hxd0pE?=
 =?utf-8?B?TWxvOVFaYzg0Q3Y2WkVuVkZoakR3VzFpbUJSVk9DbEIxUlVKRmIwYUtIV0xZ?=
 =?utf-8?B?U25KcHZTUmp3N3IwVkM0TmcyQXdDcUVkOHN1cnJlS0VWOWNXRi9NNmNnM0dl?=
 =?utf-8?B?cTNLUmJUR0RWejZxTTZpVHdHK3F6R09tUUQvc0Z4d3QyL204L05XdUYrUTZ0?=
 =?utf-8?B?d1pGSnBSNDFvWGZTYy84YjFCNlNNSjlzMzhoMEJDaUowSG1UTytQS1VPMmlj?=
 =?utf-8?B?ejZ3ZFlOKy9lUysvSkU4U1E0NjFDNVlCUEhMRFplTzEwVHdEM2h2WjNEdWJL?=
 =?utf-8?B?aUhDV2pTQks1N25FRTBEM3JSNms0Zm9sNlUrTTBXbGlyS1dPVDNLcmlyaU5h?=
 =?utf-8?B?alk4UmYya080OFBXN2ZrUzQzdkFqQWJoMlFTeWJKNlZiRGtFNGdiQnUrL3VE?=
 =?utf-8?B?SlRsaHIybEcraGRNemQyTGJ0aERLUUJxYWYzUU0xb3pRSGJkWktzUXlqYWs0?=
 =?utf-8?Q?cQzc8hN4Tg0a3P5/GQ?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 627ca768-316c-47ca-48fc-08df64da8897
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 12:03:06.6952
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: T4llinFqZstbe5k0nlXEnPLQZzAYmn5wgoT3GMz9btkgrW4FtKCtTR44AsFIro3YVLHfle9pKBpzPhk+HSk3tQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7513

SGkgU3RqZXBhbiwNCg0KVGhhbmsgeW91IGZvciB0aGUgcmV2aWV3IQ0KDQpJIGRvbuKAmXQgdGhp
bmsgdGhpcyBjb21tZW50IGlzIG5lY2Vzc2FyeSBhdCB0aGlzIHBvaW50LCBzaW5jZSwgYXMgeW91
IG5vdGVkLCByZXNldCBhbmQgcmVzaXplIGRvIG5vdCBhcHBseSB0byB0aGUgYWRtaW4gdmlydHF1
ZXVlLg0KR2l2ZW4gdGhhdCwgZmVlbCBmcmVlIHRvIHBvc3QgeW91ciByZXZpZXdlZC1ieS4NCg0K
dGhhbmtzLA0KU2hhaGFyDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBTdGpl
cGFuIFBvbGphayA8c3RqZXBhbi5wb2xqYWtAZ21haWwuY29tPiANClNlbnQ6IFNhdHVyZGF5LCBE
ZWNlbWJlciAyNiwgMjAyNiAxMTo0MCBBTQ0KVG86IFNoYWhhciBTaGl0cml0IDxzaHNoaXRyaXRA
bnZpZGlhLmNvbT4NCkNjOiBNaWNoYWVsIFMuIFRzaXJraW4gPG1zdEByZWRoYXQuY29tPjsgSmFz
b24gV2FuZyA8amFzb3dhbmdAcmVkaGF0LmNvbT47IFh1YW4gWmh1byA8eHVhbnpodW9AbGludXgu
YWxpYmFiYS5jb20+OyBFdWdlbmlvIFDDqXJleiA8ZXBlcmV6bWFAcmVkaGF0LmNvbT47IHZpcnR1
YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldjsgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZw0K
U3ViamVjdDogUmU6IFtQQVRDSCBuZXQgMi8yXSB2aXJ0aW9fcGNpOiBBY2Nlc3MgdGhlIGFkbWlu
IHZpcnRxdWV1ZSBvbmx5IHVuZGVyIGl0cyBsb2NrDQoNCkhpIFNoYWhhciwNCg0KSSd2ZSB0YWtl
biBhIGxvb2sgYXQgdGhpcyBwYXRjaCBzZXJpZXMgYW5kIGFmdGVyIGNhcmVmdWwgYW5hbHlzaXMs
IHRoZSBsb2NraW5nIGFuZCBoYW5kbGluZyBvZiBhZG1pbl92cS5pbmZvIHNlZW0gY29ycmVjdC4N
Cg0KSSBoYXZlIG9ubHkgb25lIG9ic2VydmF0aW9uOiB2aXJ0cXVldWVfZGV0YWNoX3VudXNlZF9i
dWYoKSBpcyBub3cgY2FsbGVkIHdpdGggYWRtaW5fdnEubG9jaywgYnV0IG90aGVyIGZ1bmN0aW9u
cyBsaWtlIHZpcnRxdWV1ZV9yZXNldCgpIGFuZCB2aXJ0cXVldWVfcmVzaXplKCkgcmVhY2ggaXQg
dGhyb3VnaCB2aXJ0cXVldWVfZGlzYWJsZV9hbmRfcmVjeWNsZSgpIHdpdGhvdXQgYWRtaW5fdnEu
bG9jay4NCg0KVGhhdCBpcyBmaW5lIGZvciBub3cgYXMgdGhlc2UgZnVuY3Rpb25zIGFyZSBub3Qg
YXBwbGljYWJsZSB0byB0aGUgYWRtaW4gdmlydHF1ZXVlLiBIb3dldmVyLCBpdCdzIHdvcnRoIGtl
ZXBpbmcgaW4gbWluZCBpZiBzb21lb25lIGxhdGVyIHdhbnRzIHRvIGFkZCBhZG1pbiB2aXJ0cXVl
dWUgcmVzZXQgb3IgcmVzaXplIHN1cHBvcnQgKGUuZy4gZm9yIGxpdmUgbWlncmF0aW9uIG9yIGVy
cm9yIHJlY292ZXJ5KSwgZXNwZWNpYWxseSBhcyB2aXJ0cXVldWUgcmVzZXQgYW5kIHJlc2l6ZSBy
ZXF1aXJlIHN5bmNocm9uaXphdGlvbiB3aXRoIG90aGVyIHZpcnRxdWV1ZSBvcGVyYXRpb25zIHRo
ZW1zZWx2ZXMuDQoNCkknbGwgbGVhdmUgaXQgdXAgdG8geW91IHdoZXRoZXIgdGhpcyBzaG91bGQg
YmUgbGVmdCBpbiBmb3JtIG9mIGEgc2hvcnQgY29tbWVudCBvciBzb21lIG90aGVyIGRvY3VtZW50
YXRpb24uDQoNClJlZ2FyZHMsDQpTdGplcGFuDQo=
