Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509161;
	b=5PFJsRo3o0dr9Ujs+WJRJvKbpj3XZQudVO7OuGWhKIMtDOxom4OOvqchUFwkC7H3H8DI
	 JgIfobqiAJNC4FrCyaw2vBds8P/39MAj7rGuKklJ+I+ZwS9UyNdSeydDlaUxtjvjjgiEO
	 OXF5/uUWm0Af2P0XZKfFMJ9fVfxa+74+XPZAeu4WKZF1LFwpvALQFjV/o/vqpR3b58tFN
	 AynBOGFUBAKzcbjmmmaBvxF6DU+z5pGyKAQYVy8kRJtdbaWau4JxsigFdVizoKesZe2Fa
	 lWve9Np7wBVEXsKGf075hbe90gT6RB+jz5n8ZT/zbanGkq4PqD1QMzaQ9rsRs8yjK4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509161;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=70ivF0ZTZxlXaJlI/IoRZbVKAoz476SLIyAX/6+tqgE=;
	b=MCK58wfzVk+15C+HigqtguJLGn098wuH+MvMfLP5JJ+6Gt7XzIVCrnHCz0esb5MQ6g3W
	 IPtGBcrWYVYlSe0AlCNIdgeWKfUi9ocRbL2FCRB49yoMFPNJ1lkutBUUuHWeX3M9KuM++
	 qPHJLoRysG//Q7OqME7DU3BBMts2ijEKbDu1tx6v4FNKIZg7j+C93sF6Ta2W0VmGm3ZPw
	 CzOKLbRPRkOYgjogN95ZurKQRbWRs0AH19SlJgHWuFI09EetlCtyeA+Y9+oDrJ9h00CH2
	 X3z+P5v+d7G3o0J4vkkoPppbAVgCiVYbREsbyAoY1Ys9TMXwCU6M3a1lBYiGhti0D8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=DXwM9fbI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.29
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011029.outbound.protection.outlook.com [52.103.43.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6CE606A329
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 12:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6CE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=DXwM9fbI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IZDeLy91zBhUOF2V4WxtLsTHmVSLCvFrGCPtANJWpELo/oPv2AfWU7IHESEf1ed3GwBhqdSuJk3mFU8+P4XL+zZGqzyhh1Lt3G8CHncciRnho+9XfVa/ESJaJpH8iO2jBsYaCNJQVVZzJS4+gcNaxNhNOUlrgYjY5AQkcvbVnPnRL+9I9K+KDbDIjenNt8GIlh3IP0SURgzbrYg9sbuahydYfUd2G41yVy5VUZuS9k9sPwtObL8Q9TNm0ZGkk7gjcqRn4mqyq8GDLsqr9XhkhGsC3KfV1wzbtTQyp0b1vGQA9g1m6SUBcQt4KsSB8afxO1QvNn/d/xxef7ArakBNGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=70ivF0ZTZxlXaJlI/IoRZbVKAoz476SLIyAX/6+tqgE=;
 b=srzxpltYNPbWH5U3ZVeql8XHW2H+D8pWwj5/Nv+aLq9XpBmrU4dGkxljKjTAemrNsyQBFRGNvtaiDumBzLhsg44YmNxKz2hmJAp/ToCgjdRi/2YmLRIkQQucthPtFe6hZ8ncTyozK+IMt/QRFG44woYni6Ul0HuyD+5RYWveqYmR65Q9VkI8DBy1OVytkMTNX/u7W3/ZTRjtMhlyjtz+3Mf0yh6EdkJqyWuMfL99sDNsQZ0uCNG2YqX5vmaPtauq1ZQt04fVpTnYyGqFrhiu61vAAQfMjhDARlKU6FLT6KiSM+oe1KP1eByGQFbWaKqTR9Q61ODOPQz9/x0MJkvYtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=70ivF0ZTZxlXaJlI/IoRZbVKAoz476SLIyAX/6+tqgE=;
 b=DXwM9fbIrPQoWUigfQUs5J28hExF5AQupjjpMfsHdHZ6Xxx8NnnjS+JjHw8ddDTsK/B6+Qo1vnnOHDOECoPw2MiyNHZIIYVvoQn+B7LqjHqVfkaKjEptYaPhEYtQsOW9fQHNce8AySJ2FC8dy/eyRtSNGjm96v9tuIaV6BKPO4RiXwnToE4uFBD8rQOf5zpn8Huyfgb/GbfI7vZ13yz2xv5zirxM9SavUaORJj5DRCf/5dt3TfLfOhJCfWWficzEbbin6RcJT6d9FWSPs5VV17eFjyC/azvVZ4yk3UaeYA9zecm7S3Phn82jau3RNTDg3Fzgd8U7gNPvGGsB+HIBig==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSZPR01MB8647.jpnprd01.prod.outlook.com (2603:1096:604:16c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:05:55 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 12:05:55 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] vhost: fix potential used ring corruption during migration
Message-ID:
 <OS3PR01MB10251425F94B85C352B3EC984E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <kshk@linux.ibm.com>
Cc: <mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <davem@davemloft.net>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>, <li.wang@windriver.com>, 
	<michael.christie@oracle.com>, <mjrosato@linux.ibm.com>
In-Reply-To: <20261216212859.455176-1-kshk@linux.ibm.com>
References: <20261216212859.455176-1-kshk@linux.ibm.com>
Date: Thu, 17 Dec 2026 12:05:50 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0028.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::17) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <6589752d-0906-49ac-b53e-3cf12486b554@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSZPR01MB8647:EE_
X-MS-Office365-Filtering-Correlation-Id: 8162a6c6-2785-49f1-56fb-08df5c361a11
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|12121999013|22091999003|24121999003|25031999004|6090799003|41001999006|23021999003|25010399006|4140399003|24021099003|15080799012|19110799012|8060799015|55001999006|3412199025|4302099013|440099028|10035399007|40105399003|52005399003|31101999003|1602099012;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?ZlgxcGhEY2xyMUY0Rkl5OC94ZExqN2d3R2VZOThyb01EUFZyVnp3bkVaeVFj?=
 =?utf-8?B?UnZVK1N1VUlQOEJac0NhQ0hWTFZvNFBSUVVKa09uRmt6c0huSnRKOFJ3aytu?=
 =?utf-8?B?NE9XTlFJQ0RiS2lHQTgrQSs5QUZUeUszTCsxczQvcEJaS0RpcXl6bEpsVkYy?=
 =?utf-8?B?M250aFp6OHNRM2szd2hDZnY4bk9yNFpPTTVKMWRUS0xkSFFKSE1QMitMTnRH?=
 =?utf-8?B?b05oTzd6bDBUZ1VidDM4dUJha1IxUGt5b2dFd285OUpRblptRGJOKzVoMC9J?=
 =?utf-8?B?dHcwNWhPenZCcTQwWTdTNCtOSk1rRmwrUkJhbmM4MVlRZ1QvOGoxMmkxZ0wz?=
 =?utf-8?B?dXlUb1F3NWJQSjlhYU1iaVd3UTZtZnFabERwWkdJTWVHL3RaVlNQRzBFUnZo?=
 =?utf-8?B?Zy9mMXpHMFJhUlVhTzVaQWw4VkpsZ1F2NkQrQWZzWStEU1RpbDhROXhGL2V4?=
 =?utf-8?B?NWpFWGxHaUVJUE5hcjhwZllRajFCUWdZVHh4VzYrWnJTZWQreHR2ckFCOTdU?=
 =?utf-8?B?UHprU1JRdklPU0NBTzNvODQ1aGxRSUhxYlV2TExpaHI4QmY2b1F6K3FvRmU4?=
 =?utf-8?B?aWpTamFWY3I3eDdYdnhVRnNSR3RmOEVxZGxQNjdFK0V4ZnBoZlZMWjg1aytN?=
 =?utf-8?B?bVF5djdyS2xPaVo3TXVaVjFZc0VCZjV1dnVyUEQ1cy9ldE9UY2pqQzNoSTFQ?=
 =?utf-8?B?N3h0dC9BMUxaMndnSzYxWHZQdFViL3A5Zi9qalYxWGR0ZVB4ZFJESXBHSjQx?=
 =?utf-8?B?dW1Ma0lmVTJXMWhGRzAyRXNrNDVBYk5pRGY3Zi9ETHdWVTFxRTZLT1BlV3dz?=
 =?utf-8?B?TzVkR1hocEhRUE5IODBHSzlnaW9tNklLOSt6VWJiVWE2NXdtcUUzY1FmcVp4?=
 =?utf-8?B?eEtzTzczSVR3Q2RhaWxJdk1wQWVLOVRMbUJ6SERaM3JJT0RQcnhPeGd5Uk1S?=
 =?utf-8?B?RkdLVmpUMmM1cUR5R3hTcEV5N1FoUVNzL1RJQkFjY1UyQXZncDVOQ3gxUkxH?=
 =?utf-8?B?TldDdEhEYk9nMjVMQTROVmV6OFE4NmdnWExvMk16RmNCdTF6RXprYUMvMkdH?=
 =?utf-8?B?WmRzQ1cvY3VvQVFzS3Yrcmk0SVFUcloxM1hBcGZiZlJ6ODZSdjVHQTFEQnNy?=
 =?utf-8?B?a2srVzlmUFhxL2ZsazRiVlpjaW9QQzI2RHFHWDRkMnBIdFhuZHRSVUh3WUhV?=
 =?utf-8?B?bUEwMlpCemd5ZjJWU1J6a0dCWmErdGJOTk91SE9pU1RQeGppbW5SQm54WThO?=
 =?utf-8?B?ZW5BeFRza0FURk9iQU5QMHZDTkp0MkxWZ0VGeGhJbGUxWDU4RktNci9RanFk?=
 =?utf-8?B?OUM1dUptbTljVDRjd2JkRDdGYktZTFZkVUp3bmdzdmNyVWNkOW5GN1NFdW5y?=
 =?utf-8?B?Tm4xdjhub204NGtieG1ZR0dyQU5YNE13elUxWHFwZlhKMkdsVW4zaksyc1ZD?=
 =?utf-8?B?emo1Sys5U0FGb1ZqS244ek4wSExzVzRFUkRrTVBnSXNadG1Va08vYWtDUWZS?=
 =?utf-8?B?bEVWdGxLSElucUMvenhWZXF1Sy9kVzkrcFROMXZXMHZPVjBmRWJLclJKVzlQ?=
 =?utf-8?B?Q29HUk05WlBIK3U4Q2pxd1FaQUUvUHp2TVpMYVFWVDBxQ3Y5a0lKQXBXbnVj?=
 =?utf-8?Q?Q5NAo183+HljT3Usww9WFeaFAkz2+cormUb0PNLyJ5iM=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NFMvMHZDTzE5c3BrN2ROaGtsd2pvSTQ5NENjUG9xeTEyREhvb211cVhTMnNp?=
 =?utf-8?B?M2ZSNUZoeHY0TUFDZVhScXRhL3BQVm12dkhhNnl1N3VHV0JFcVFaQnNGY1NR?=
 =?utf-8?B?UGd0VkJmS3J5M3k5Q1ExcTJKRlRRckRFYkhEMGcvS2dRSy9qblRtUXlRVHdH?=
 =?utf-8?B?cHpRYS9VMkZTSk41WXFCQnZSTFU5R3VXVTBmUXhmaUtLK1IwWUNBQ0NENmdH?=
 =?utf-8?B?TnVxejFMNVJZUG1wMGx2NnZvUWFzcXlNRWhkTkJIeWF5ckt0KzVKMDYyRjEx?=
 =?utf-8?B?TlJxRlVKSHFzMlFMMXd3SEhZbWs0V0FyTVRxMWpoR2dQTHFpOHhSRllRdmxQ?=
 =?utf-8?B?TVJwa09aSTVNcGdKLytJajVaNDgyTnpneldodDhkVEdpVEZmUjJJWWc3R290?=
 =?utf-8?B?QUczZXFBTXQrWUFmMGhWNkEzK3hJY3ZnaXlNYUtPMW9kMGtEWWovZXpnTXJ1?=
 =?utf-8?B?dEs1VXpJNkVEWThmVjJkamdTUDA1RjNGbFpadnVpUVBMV1dNYWh3d0VuNUVE?=
 =?utf-8?B?amxEN1UwU1lmNVQyTHVod3FPZm9abm43ODFjRGFjWGtvdGVIaDFKbFFUM2VK?=
 =?utf-8?B?RzRVRU1WRDIxdVhuSXJENFJwNUVrU0JUbXJ1YjVDVlduOGFDS2JUVE50NVI0?=
 =?utf-8?B?dzZtZ2hCY2FwOXk3aWhhcDE2M0FnMy9RK1dCRHZZZnp4aE9wMnBRSUZIcjdh?=
 =?utf-8?B?ZU12ZWgrMlRiUjk4SlVnUWJwTmhGWUtjSUxYVjRVWEtoZUxtWDN4SDhad28z?=
 =?utf-8?B?azR6MGl5NUtZY3ZCOXExdnNvL3BndmsxOHlOMTJUT2xvZG5nZ1JJRkxxc05I?=
 =?utf-8?B?dUdjY21abjdNT1pPTFp3Q2lJTGp3SWdobGVzeWc2amZwVVltcmx3eXRrQm1U?=
 =?utf-8?B?OXhUa1ZCNzB0QXhheTdYWks4Nnp1S1VnZjNkcnViaVFOM0ZiQW1lR3lDVkd1?=
 =?utf-8?B?bGtIZ3BNbmlVbHFrM2NoajUyOGFobjJPMTZrR3VaSmhrWW03Y2VZSzE1dkNC?=
 =?utf-8?B?Tm1SS0lEcFppTzdURVJ1bkZJUFhZNStvbVpOTjZSU0dUSTV6WFgxNmxtY0xj?=
 =?utf-8?B?OWFsWmJ4ODNXNjFSdVIxY0dQZ1grbG4rZXRaUlVKTFE3ZG0wYUJ5TzhlUGla?=
 =?utf-8?B?SlNsRUljejVhTTNiNWcwNzZKREtWMHIwK1phSWc2L1AwMWVldTRCTnlPbHZD?=
 =?utf-8?B?d0U3V3BaMHBQUFVSd2JDTmhqZnU2SWFodjdKRWh1RnJHVlI5dytKQ0xFck9R?=
 =?utf-8?B?QXRmMWdHV2VEc2NaWS9BZmUzZGxvNytHZC9EVWRqRXR4T0ttZ3NBdWxaOUNF?=
 =?utf-8?B?dTF1ckVjZkZuL2VoV1pWY2IzSDFoK3VwS2tsWThFMmFUUCsxcVRjSU9DalFL?=
 =?utf-8?B?SVBjVDJ3K1RJa2tpNzBGUktGL21DQnN0dFFyQTRZSjBhdWxvY2JvRWhxWmpF?=
 =?utf-8?B?akk3clkxN2ZlNFEzWFFUejNtRllYSSs2b3U1U2wyYXNuTXBYQkg1UWsxZ0VG?=
 =?utf-8?B?NWhyeFN5cDg5aERDTHh2aGxnZXBrTXc1a1MxOE4wK1UrMTFqd083a3hLU0NS?=
 =?utf-8?B?QnNmWHZ4UFJNdFNnQ2VMVEpMaExUemVFTVZMWHh0dDQwTnA5L2Noak1nUDZ4?=
 =?utf-8?B?bGgzZkJ2TnJuZDBKdllvOHF5WUNCWWJhQWxGSkN4c0pRYXQ4LzlmWHprRDhF?=
 =?utf-8?B?U3prQTZCU2t6OHVxcHp1a2oySUdKeS9oWWhrRi83MFE5c0RqMGZwOGNzR0kz?=
 =?utf-8?B?eWZheEQ0bnF2MHZsc3dISitCSENHQU9NNFhUb1FYYWJpZlgyR0paakFKWTRC?=
 =?utf-8?B?RG8zWmFieHlTaWJWTXBJbHE2Q21TTnN6cjE5SUtFWXVhRldEclpLM3RKZ3BZ?=
 =?utf-8?Q?C1drcTYlIkIB0?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 8162a6c6-2785-49f1-56fb-08df5c361a11
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:05:54.9836
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB8647

Is this the same fix as Andrew's from last week ?
https://lore.kernel.org/all/20261211142519.94248-1-bugs@stellman-greene.com=
/

> The loop in log_used() always does only 1 iteration because
> successful log_write_hva() overwrites the loop limit with 0.
>
> Introduce a dedicated variable to store the loop limit.
>
> Fixes: 816db7663565 ("vhost: correctly check the return value of translat=
e_desc() in log_used()")
> Signed-off-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
> ---
>  drivers/vhost/vhost.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e24..224c9b8d03df 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *=
vq, u64 hva, u64 len)
>  static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len=
)
>  {
>  	struct iovec *iov =3D vq->log_iov;
> -	int i, ret;
> +	int i, niov, ret;
>=20
>  	if (!vq->iotlb)
>  		return log_write(vq->log_base, vq->log_addr + used_offset, len);
>=20
> -	ret =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> -			     len, iov, 64, VHOST_ACCESS_WO);
> -	if (ret < 0)
> -		return ret;
> +	niov =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> +			      len, iov, 64, VHOST_ACCESS_WO);
> +	if (niov < 0)
> +		return niov;
>=20
> -	for (i =3D 0; i < ret; i++) {
> +	for (i =3D 0; i < niov; i++) {
>  		ret =3D log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
>  				    iov[i].iov_len);
>  		if (ret)
> --
> 2.34.1
>
>
