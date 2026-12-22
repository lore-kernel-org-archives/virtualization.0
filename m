Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797969460;
	b=LVHwuRbIM6aXYAntLEWfNqQI1qhHeUtl0iSYyorje2wV8NXaXxagqAPiNqU7qsAMU/dK
	 DFAZVplbAYIiiiN5lryjTfSFhBjDu3poDiuAJhKMrnQPZwLKmWhJMwlQTrx8DtfVk/65h
	 2fcDFA89n/3+NJMAa7zXDZyrqP1JAvmXOpsZK4x3aN31tfcczLM92jjjqHarzinIghg3J
	 StippwzuizOybqXmLtKzTKEr1g/citz9rs48ar+qWVk3jwtsf1MXJjQbV92nGwvB9D2pT
	 duKaBgHmuzdqDqKUrljBcwUoY1ayeu+90uj23WgJV8wpFpYqg0Y8/W4RW9bxH+qZVaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969460;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=a552zhpElpv3eG2bKIn8F5pQa3IxH7R5l/B2O8Bze2c=;
	b=nnEtoceaHEnin7uMdKV19+ZADWcO4UeG6SuiT12WcH91ZFbIPetu0AoHKBR0lTGZy+9Q
	 u4orgqZG2rQd7SuYjNQxa8M/SoeHJZNBFNU716NZeK9iARlZeN0h9vAndYg1dxQOfZuuS
	 T+R803TWw/PET9VEeKzqKz2ytIlQM6OH24umZ/sijv4SydzCwRz/o6JowszFLfgAQbqED
	 ahgTWVio1MweRquorLF8smgR/1uEr5fbYbh0BMyaAwdc9FjB4ZtqMIulwXzzbHBRVW/Lx
	 d+ScvMYGyhLe8Gr/UGFcyhcu4wKan1oF3KYaTlIFZkfc5akY6HAf6ERY/dE4zF5MzeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Vb+EA+op;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.8
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013008.outbound.protection.outlook.com [52.103.33.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12170606A333
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 19:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12170606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Vb+EA+op
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eFJq0X1T9DuS0XT2YqX5dPaWHJTQVKnPAb/Onsgyh7SrVcYAuw1bOlE/AbwpovsEi2ECGYu7aKuP0DPHdy6jtLzr6lBSBk/IbfSQWNXSwu9Op/kPOZkAJMrd2Rb81AwtsR90QAVdNjM+i17PVd3Ln0YIdHrkTeyEank6J+hmWa24Oz1fbF92kV9Cyh2q2NZU//e1LXz3FODGTQrBeGy3l10zEBjdFquD+iRS1ljtD6RhnvTmO9MQml0apo4jB1Kt0xkFhYn07rOu5TfhVzF+4JsB9GfqdRp8wBNtH4uU0+2i96NxDOKOiAmXoM7gMfW0856yCA+4LLcj684iPz7eKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a552zhpElpv3eG2bKIn8F5pQa3IxH7R5l/B2O8Bze2c=;
 b=QCa0K9BaywdkEMezc0sFMSjAUFGQZT8wI2ks6+WAoG2E8a9HZi4+8scslicieV+0P1HOReQkn8CZe7emrhbO1bcknCqL1wYHCSHFoC4VblnXVsvdKWApFaB90CVTLUCB2ueMSuj4jGA054YYjlTKGPb2qxjegr1HX2QmtmiQgrTnxV7l5SPWzYepTPc7PAAVgs8bSxsVXIiXMRSgAyAkmIsHsJYa9MPHPLS8uh1Yp84lnxWCdFgqP1HjrXRtZdLv/79+dY1AygGAL8Q0nt8a7qoYrd056caGV8QropityVe8TEpsH1T4RYizjiixxmXwDwYjy1xSuPhZhVi5P0tbmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a552zhpElpv3eG2bKIn8F5pQa3IxH7R5l/B2O8Bze2c=;
 b=Vb+EA+opvHEL4+aUzCokK1UvLmhyEnBw2ZrkATNPTKdhCMt2BwpmyNBWA7QAMRZ3MxUWr6U22nEvMF0JkX8Zv1KOMrdxxgkrmohwnZTdhSDq31TKlVb0JrP578qvg4F7IffV+9rOdShMih+vFo8lvGuTEwt117D2ek3zV+Bj6TPNI1GoCRgDFwL88Q2ya8LF8uqlS3Lv1akRdDSqYdWiFu5EUIiEgSv8W2LQGlKLfXmv+G1dgBtxwbbGv9Nnk65oHfUzJO23ySM0O0gyGVcvx1NcLYp0OyUgCRKM9Ixz/h2cja3lH44Asd6Q7Rt8nK4g3a23aZTKUbTFWxY2i4jz6Q==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PAWP194MB2184.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec 2026
 19:57:37 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 19:57:37 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Jakub Kicinski <kuba@kernel.org>
CC: Stefano Garzarella <sgarzare@redhat.com>, Bobby Eshleman
	<bobbyeshleman@meta.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, Stefan Hajnoczi
	<stefanha@redhat.com>, "virtualization@lists.linux.dev"
	<virtualization@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v2] vsockmon: require CAP_NET_ADMIN in the
 initial user namespace
Thread-Topic: [PATCH net-next v2] vsockmon: require CAP_NET_ADMIN in the
 initial user namespace
Thread-Index: AQHdkk6xNV2VEH5m10GX1jw3bbHJAw==
Date: Tue, 22 Dec 2026 19:57:37 +0000
Message-ID:
 <DU4P194MB2971C7BE11416E759CF1DB00A758A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261210-vsockmon-init-cap-v2-1-82fcae488abe@jamessawyer.co.uk>
 <20261218162511.3b9b2d30@kernel.org>
In-Reply-To: <20261218162511.3b9b2d30@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PAWP194MB2184:EE_
x-ms-publictraffictype: Email
client-request-id: 5179cc44-6042-4bef-ad37-1c26fa744040
request-id: 94af5d86-bcb5-4bb6-35af-08df6065d3fa
x-ms-office365-filtering-correlation-id: 94af5d86-bcb5-4bb6-35af-08df6065d3fa
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|37011999003|15080799012|25031999004|24021099003|22091999003|24121999003|55001999006|12121999013|4140399003|25010399006|31061999003|38102599003|8062599012|19110799012|8060799015|440099028|3412199025|102099032|40105399003|53005399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?Y3VjbTVpWlpDSFMwZG16ejlYWWd2MERNV3k4eVM4STRMS0xTekNTOFhnNC8x?=
 =?utf-8?B?ZVY3VEdlYUxVKzVQbHVNNTRSRmFjYkg5NW1OQ0UyalBweW45d1liRU1jdkNE?=
 =?utf-8?B?MFEzR2hSak5qU2VBR2lzWXp2QjloT096djRXbmtnUExhZHV1RVhjSWdveXV6?=
 =?utf-8?B?cXQ0RjJnUTd3cFNxbERZU21UK2hnUHp1ZVRDSXg2ZjhZY3ZGc25VRWRaLzdS?=
 =?utf-8?B?dmk2RFQzczdLa0V5cDkxUHFJS2JPVjdhWVB2K0pNLzFZMWlmYzNRMlJTQUhp?=
 =?utf-8?B?R1lRNjdSeGlrSFlZWjF1SFpRc0VMNTd0K1lGbnV0MkRoMUJEY29xa2RmSEpy?=
 =?utf-8?B?WDdrZ2NzRmgwbHBUUTg2czd6b3B0RUtjUXRrZU5KUlFDeDAzWXlDamVZUGN6?=
 =?utf-8?B?Q0xMdDgxaWo0am5jM2tNRVhDbnJVNnl4TitIT0pRVm9IbllFbHhadTl6OStI?=
 =?utf-8?B?cDY1TVlONjQvc25jTE53UGQ4YnJQOVF4MmNsT0NtNElDbG5pYWVnREpUTEZi?=
 =?utf-8?B?UkkrdnFyUzUzc1RzemZoS1JPa3c2SFJYVnZVNlk1TTU0UVFSeWpQWXBYTHBt?=
 =?utf-8?B?OFhheWdBVHFvSHhLTlJPNnVyWVEvODVXQlRkaHk2b1NLNlM0dGpnNnRjeWt2?=
 =?utf-8?B?SmdsWDQwWlZPaTFEL3hocVhONjE3U2NFbk5kR2o1K0c1cVdGRDJmUkxNd2V2?=
 =?utf-8?B?Q3JjZWlNQTl3bi9GM3J2Zzc0bk5xVmI4dlEyQ0h6UXJxck8wOTBaMklQN1k0?=
 =?utf-8?B?eTZ4KzNiNzJPSDNjTFZWTSsrbzluaFh0RzcyZXZXamRNL0t1bitPWUVBRC9L?=
 =?utf-8?B?OHZBWXUzY0o1RWZOdWZsVUF5djUrbFNQVlBWZ3ZlVW90L0xMQmdWNy9Ld2NJ?=
 =?utf-8?B?dGxtNmVKT2NWUWJVQU5kWEdOY2Y1RUkySFQvMU5BUnFDUmI3bXRjUTlGYmRZ?=
 =?utf-8?B?a3phejJiaUM0UEpxT3E4Vkh2T0hRRHVCQmJhZkJtMlUzMkFwM3hRajFrSnFx?=
 =?utf-8?B?ZlNVUmRYVVBOMVBuemVneUJCZGZNemtnTGFSWXJGZ1JPM2MwdFl5N2ZCLy9K?=
 =?utf-8?B?YTdmSERncHdSampqUks5c2tXSVg2UzdMTHlUbnB1ZnFENml5aklpSHJKT0Vu?=
 =?utf-8?B?VHNPcDJHeEpqeFlRSkl0eW5DY2tCd0tNWFRTYTBLM1BGR1NTUTdLSjJIUFFn?=
 =?utf-8?B?dVQ1enE0T25jSE5na0tTNmF1Vk9BY0hJWXVieGZjakhOdjlwSldkQjNpYmVp?=
 =?utf-8?B?V2ppOGJlQi93R2FHTmw3eVpGNk01Qi9QTnlGNEREZjZZcmtNVWRXWmJBN2tm?=
 =?utf-8?B?UkVRREQwV09nY2d1SGhaVlNtYm8xMUQ3V3NvcFE4VFYwYk1CZm9BM2tiWVh2?=
 =?utf-8?B?cGlRQVhCVytwVmpPM3pEWTVDbVpLeFUreFBXWjF4ZDJPZ2hhdzZNTmhtMjlx?=
 =?utf-8?B?ckt2UVQ5TXA1R0hPVDExRktpbTI5eEZtVE5UZVF4ckFKTzZxbUtVUHEwV0d1?=
 =?utf-8?B?SGZwTkJuT3kxMDUwRDhNTDVRc0krU0JMMHU2QTZ4YTloVk5qVGNXWDU0a2Z4?=
 =?utf-8?Q?Yc72pjAV06dlt31eh75SexCjkprYwNxYmlHiipelK7Or4+?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dlRJU0o0R3JTR0N0cXFQazYvd1RaaXAvZFB0YmZnZDU0Z0c2VWE5bjRvRGhC?=
 =?utf-8?B?dXBGbHpQWlJuTld5bXB1Qi93VmJnU2ppMm1jZncyajczQ2ZCRUlqVURPU0Fa?=
 =?utf-8?B?dzI4bEUwM2JKUSt3UHBRUUZ5ZlJYRkpsNnVzWHlCeSswYWwvSWh1YzNsUlhM?=
 =?utf-8?B?ZDZKQ2xRRTI3Qks0R0FoZnhPVGlUU3M5VU5KWGpzanMwaFkzWWJTY1NwSUla?=
 =?utf-8?B?WXpLcHREeURuL2M3K1NmeGRwRmZpbE9ZNFo2NksrU01IOFNtdDJvZy9XTElh?=
 =?utf-8?B?a1BXeTJtUTh4d3RtNlhjMEVhN3JmWXBaTURFbFp1K2lua3l1VERFT2g3bGRv?=
 =?utf-8?B?REtVeFlVQmt1Z2ttOHZwb2RML0JLUENwNDhyT2dYb09SVUE2by8zeE0wbVYz?=
 =?utf-8?B?OFBkbm1va3M4NEZOWjJZRHNmT0p4d1BjVVZxNW8vWG1yOC9KSGlKNUhqSlIz?=
 =?utf-8?B?SDRRUm03L0V2M001Uk1KWHIxZ1VqR29pR3ZGZWswWFFtZEJMRXRUcXVMdzZZ?=
 =?utf-8?B?MUNZa2FsYkF1eittdUFGdWhEWG1ubzB0MEpRWUtCZWU4RjlSd2VSZmhjOU1C?=
 =?utf-8?B?OXR2eEVzZWV2cHorc2MwZmY5ZCtWaDNGaHYvVHo2aWlYM0M1TU5EYjZaekFE?=
 =?utf-8?B?UE9WOWRFS0FwSlBJbXcxem1DTWdLVE85NjVCdDRseGFnK1Zobk9KNG9ab25l?=
 =?utf-8?B?c3JHQjFValNuMEZHOUJtcmRYSEM2ZUk4V0hlZ0dxL0RYQnRGYkF6MXV4eTJK?=
 =?utf-8?B?a2ZDWnoxWlZ5OXk2UmE1a3dkakl2UzZpamVubGNDbWgvK3M3eXZ2TDdsRjhy?=
 =?utf-8?B?LzI5cXl6L1lieUF3bG1xU09xcG9PcEZ2d1dod1FhTDkxdkoycmtjQ0IybERP?=
 =?utf-8?B?TDhZM05iS2djQUpUY2lLUEpIQjZ2Z0tqeXZVcFIzeE1LODZ0WVBiamhXMzlO?=
 =?utf-8?B?N1VYcVVjMmlVWVFIbzYvVzdVUW9INE5lbzh4OUxXcXRGTWQ2OFF4VkFxT3I5?=
 =?utf-8?B?OHlTUTh3TzFCS3dwWnZvamdFWmlLMzVxK2U4aXFnS2ttTEZrN1Bhci9QZ0Rt?=
 =?utf-8?B?Tmh1aTYrN1M5ZFJYTjhWbjRqdFJ5NUJYNW9WOWNzR3N6VDRrenBBZGVHczZu?=
 =?utf-8?B?cS8xOWM2Y2RWUHpMY3dOdlk2czc1azV2Mm9Xc0N4ZnlTQTN3aytZQnZVVC9n?=
 =?utf-8?B?ZTNLaWlrbEI2NVNrcmU0T2c5ZXJoeSt6b1hIKzlpU1lJMkoyeDBJWFNjWGk2?=
 =?utf-8?B?cklEZVhCb2JKK3lsMGlPYkt6OVJ3am1IektiektHanFSYnlJN0FJNm9EQUxY?=
 =?utf-8?B?UVJMTEV0UXUrR3ZYS2htbjlibHVxei8wM1hndnh6aHBkUVRFSDE5L1N5a0h1?=
 =?utf-8?B?dzQ0aGpLYm5GMEJrSjB6NDFNakNHa0hyT3dzaEx3N2hBNWRscSs3TmVsY1JQ?=
 =?utf-8?B?ZERNZ0orSWFCSWxNZUVlL2I0MWd1Z2FTYU5qdnJJeEFPK2Z2T0RsSHQwWDdF?=
 =?utf-8?B?UHpaakRkYjdrV1ZFdkljd1h0THcrR3ZaOGxjcFIvclVPMEx4NkxnRGJwUWsv?=
 =?utf-8?B?QjVrZFJkTGpnQ1N3TUxRZkZIS0V3M2xxMm84ZEQ4MUJZL0JhOWdwVGoyRGgw?=
 =?utf-8?B?MFp1OFhTSnZadW50OFlFWkpQeklKYlNXbXYzZXVaTGx2TkgyS2MxMHdPQ1g3?=
 =?utf-8?B?U21SU0pPcFRkVkdQNFViUUtkQWpSQitNMW1MekRYQlFZZFZUeEphdmEwWkRZ?=
 =?utf-8?B?NlZJVXVXeXA0R21UMnFnS3pHNFZqUkJXREp6Vk1tQXU5Y2t6dklpcG9pRlR4?=
 =?utf-8?B?VjZROS9oQ1RzQTJmSUhuc2FndXBQV2lzM0VYdkpRczBQdmhmaUdra09WRm1v?=
 =?utf-8?Q?S4Dsm2sSw4wsT?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9708C949B4D46A4FB77321594BB0087C@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 94af5d86-bcb5-4bb6-35af-08df6065d3fa
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 19:57:37.3939
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP194MB2184

T24gRnJpLCAxOCBEZWMgMjAyNiAxNjoyNToxMSAtMDgwMCBKYWt1YiBLaWNpbnNraSB3cm90ZToN
Cj4gSSBkb24ndCBnZXQgd2h5IHlvdSBkbyB0aGlzLCBUQkguIElmIHJvb3Qgd2FudHMgdG8gZ2l2
ZSBzb21lb25lDQo+IGEgc25pZmZlciBmb3IgdGhlIHdob2xlIHN5c3RlbSAtIHByZXN1bWFibHkg
dGhleSBrbm93IHdoYXQgdGhlDQo+IGltcGxpY2F0aW9ucyBhcmU/DQoNCllvdSdyZSByaWdodC4g
V2l0aCB0aGUgY2FwYWJsZSgpIGNoZWNrIGluIHRoaXMgcGF0Y2ggYW4gdW5wcml2aWxlZ2VkDQp1
c2VyIGNhbm5vdCBjcmVhdGUgYSB2c29ja21vbiBhdCBhbGwsIHNvIG5ldG5zX2ltbXV0YWJsZSBv
bmx5IHN0b3BzDQpyb290IGZyb20gbW92aW5nIG9uZSwgYW5kIHRoYXQgaXMgcm9vdCdzIGNhbGwu
IEknbGwgZHJvcCBpdCBpbiB2MywNCndoaWNoIEknbGwgcG9zdCB3aGVuIG5ldC1uZXh0IHJlb3Bl
bnMuDQoNCkl0IHdhcyBsZWZ0IG92ZXIgZnJvbSBhIHZhcmlhbnQgdGhhdCBza2lwcGVkIHRoZSBp
bml0LW5zIGNoZWNrIGZvcg0KbG9jYWwtbW9kZSB2c29jayBuYW1lc3BhY2VzLCBhcyBTYXNoaWtv
IHN1Z2dlc3RlZCBvbiB2MS4gVGhlIGZsYWcNCm1hdHRlcmVkIHRoZXJlOiB0YXAgZGVsaXZlcnkg
Y2hlY2tzIHRoZSB0YXAncyBjdXJyZW50IG5ldG5zDQoodnNvY2tfbmV0X2NoZWNrX21vZGUoZGV2
X25ldCh0bXAtPmRldiksIG5ldCkgaW4NCl9fdnNvY2tfZGVsaXZlcl90YXAoKSksIHNvIGEgdXNl
ciBjb3VsZCBjcmVhdGUgYSB0YXAgaW4gYSBsb2NhbC1tb2RlDQpuZXRucyB0aGV5IG93biBhbmQg
dGhlbiBtb3ZlIGl0IGludG8gYSBnbG9iYWwtbW9kZSBuZXRucyB0aGV5IGFsc28NCm93bi4gSSBk
aWQgbm90IHRha2UgdGhhdCBhcHByb2FjaCBpbiB0aGlzIHNlcmllcy4gSWYgbG9jYWwtbW9kZQ0K
c3VwcG9ydCBpcyB3YW50ZWQgbGF0ZXIsIGl0IG5lZWRzIGEgY2hlY2sgd2hlbiB0aGUgZGV2aWNl
IG1vdmVzLCBub3QNCmFuIGltbXV0YWJsZSBkZXZpY2UuDQoNCj4gTG9va3MgYSBiaXQgc2xvcHB5
LiBEb24ndCBleHBsYWluIHdoYXQgdGhlIGNvZGUgZG9lcy4NCj4gVGhlIGZpcnN0IHNlbnRlbmNl
IG9mIHRoaXMgY29tbWVudCBpcyBmaW5lIChleHBsYWlpbmcgdGhlIHdoeSkNCj4gc2Vjb25kIG9u
ZSBzaG91bGQgZ28uDQoNCkFncmVlZCwgdGhlIHNlY29uZCBzZW50ZW5jZSBnb2VzIGluIHYzLg0K
DQpUaGFua3MsDQpKYW1lcw0K
