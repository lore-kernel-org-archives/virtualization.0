Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798027457;
	b=XY1JQReOt4bfFKRA4871NcZc13I5k/mChjHGe9iUzBJKfEReTGFGpLzB7RUkwzd9/Y8Q
	 bRl7/ws86edwf292X0RqVECRijwkamEszkWYlc/oKeoCSZRizAPOnq5sVAuFDyOyEGhMq
	 HBi9PSK4uu4JNtpSCzyBnKtrBnN7U6Rg07mUmf5low9iNuLRRQAzTktcQHjapG5VHJXTN
	 0irYxE/xSM6byS8SS9/U4ztUfvlX5eOkNcY5rddpfp1Ix3b/V9VbhxDW3pMYAbs+UGjc2
	 nUnWAw1IriRmusSO3xiAJ9uOO6osG26j6GUB9LMsJnhPGWzZ8A9FiLQZzH16sYQHERA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027457;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:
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
	bh=mpcKVdlajCSSm4AYKIHyZ59SyEODnIL704XZfVuUGcA=;
	b=sbkzAyF/1d9l6T8hJNZmEG3rWtA6kOoz29PDWLuDwJie4YWxBcZuKNBnqKwBoFEVYIlW
	 CWNwUl19bbbnyf/Lf1+qonM1PdYQbjMu/yT+ygYU0qFOr5Evbbwc/SMYIlZXZ/cK49qB3
	 inwJLXaSR6vlpSZv4S03akRMP2qXrEKl7SNa+XaYrNGgs7fLuOrqktZFlQJNKCtxAefPE
	 5QxlmgqbfV7XvIPvwZOpEouQ7apUyXBiQuNdfdOVw6Dr0FOPk4YnsCZhPQtQB6LXIEtJQ
	 Iv/5/okhUew9s6sfM5cUORRZ9qSGqfxupRw4nqQ5koPU8OUI7RJkra2St3Cpo/p0Raw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BzCJMy8w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.75
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013075.outbound.protection.outlook.com [52.103.35.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8B9606A31F;
	Wed, 23 Dec 2026 12:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=BzCJMy8w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LtchTL509PfVOGK+eMhXTzxgL0eG3MluSCcxkWYPUyfxZ2jkmcxf6O52sWrUFEs1ni9Iam821xNPemQXZC8Vzpepa/Dht54tY/FZuINaNpZjcBVBnmfEoWYFwujvHNmUxvOjEsDMkmordMgbo51cRPxUE0TYvbOah21o1hktMRiO5sEIuVmSjnM70nw5EMNqvdwFu+jIPmhl7iCkruDz+Jk+EHEaK7vvcOYKOhpRzsGwEMdAonlcASX1wxPxlDEhJrrMucum1hk4+dxpCvUcbEIkaW6W6Tw2+u/m7lwFaN66Sim13N6HYPgKm4bBvwmekv9Ny93YrAFLw7pKzdFmTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mpcKVdlajCSSm4AYKIHyZ59SyEODnIL704XZfVuUGcA=;
 b=ErMyBjF7niZDEDKgBh3Qrg8qSt1xupnxYuS+wQ3Snrd2ZprfYfpQ/2CcUHl/T+4cza8yl3DgmOw6t5UauNffmYdQUiQnGljXs37Ic8JBvFXqFD7eVzQwGuF1ssIu2MZPXrLWdmASQW82aa7Mgefj0t73YXLFFfpdDJxjm6jB6jOGXmFS2L8iswYRF12NOMFaJnFf6LSiR/AV5tS9irQwGhFelJa47MewrnNmUGlgbAAZyrjlT+nv3AjCkZIY4cIQ4lPSw4rhaZ/8BkkfjzIh2Qj8SPyq48XwvzpEFBbqglbIGQvHS/W1b0QXN7q1bV9fUVjdOZ5G1OBgQO0vm4IFeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mpcKVdlajCSSm4AYKIHyZ59SyEODnIL704XZfVuUGcA=;
 b=BzCJMy8wTJF+KygjacJbYGXtKQwC5Ytkb5fijSgWbo6fKOKjXsgMruu/5kFYxk74tIDPxYLml8Pa2Y+cpXHtVlp83f957bNHOAA0NL4ZdDa7bsX3FvnQb7N/8JkErJkg/0sOqdzWIYpCxDBlvI/mtG7/fEri/GhAI3EUImuXhb0DVOMRDESeNF/dyAYhZPkAGIsLNL/h0RgwqmNc5nfznEoj7SiDKLmXoGK4OouHFJiFeHtLkyE131COL690qtEdbLe0oZkWD5SGoMuEbzsvmOkh3eP3yvQFpvUq27bHM7AlbDhVmlUYReKHF8xvW9L7WQlRkHMajgtn/CQEULxBeA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM8P194MB1108.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 12:04:14 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:04:14 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, Dragos
 Tatulea <dtatulea@nvidia.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason
 Wang <jasowangio@gmail.com>, =?utf-8?B?RXVnZW5pbyBQw6lyZXo=?=
	<eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, James Sawyer
	<james@jamessawyer.co.uk>
Subject: Re: [PATCH RFC] vdpa/mlx5: do not use a fixed Toeplitz key for the RX
 TIR
Thread-Topic: [PATCH RFC] vdpa/mlx5: do not use a fixed Toeplitz key for the
 RX TIR
Thread-Index: AQHdktW6AEQ9KHh1K0yXB0G/EUoNRw==
Date: Wed, 23 Dec 2026 12:04:14 +0000
Message-ID:
 <DU4P194MB29715BDB5E05B73C69E08F61A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261223-b4-vdpa-rss-key-v1-1-e4d3bc1a36ed@jamessawyer.co.uk>
 <sashiko-outbox-285257@kernel.org>
In-Reply-To: <sashiko-outbox-285257@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM8P194MB1108:EE_
x-ms-publictraffictype: Email
client-request-id: 6565f6cd-0a70-4dba-af19-2da7f69f21f7
request-id: 07df2a31-fdf1-4928-6b0c-08df60ecdcea
x-ms-office365-filtering-correlation-id: 07df2a31-fdf1-4928-6b0c-08df60ecdcea
x-ms-exchange-slblob-mailprops:
 P1EfU6pZOd/ur0QDa6YmBjuOVf78JKonYvXe88IaPX0X0BNtSjS7AatnP1iKRzB21UqbAsCYhLpA75+A5aysSvoSnfa3eR4mTd5agfslANjMpkszbKx3TYZLWBciaPl04xU0Ze2zyL0sAOfgeR1zS2jASXWHt9dSyFw2TDnlQQhJUkoU4tNIsKw6QeIxV2K45nvZkm7O1dC1HW+vwWtAJrSFDgNjj3ewxoJMnEQOIdYY+oNzPk0XW0UWlPdXDvaLMmeX5kmHUSod9iQDCnxCAmPI0akMedM1DF/rf9+571pEn3sf18pPiaIk92I07d0HBhkXIzLMCAQFiEIFY4PCyVc+xfMbL1wzBfUcByaNEwU5hGxLItJ79Fs6GOGBV9gTsC7Wse2vpbd088yOjBMY6S71Cro/oN64ObCdBT+OaJK1uBCLRUPwCNgvr+ScHixFy/RhHUB0xXlMOosuCRjw2MtmfVPJ2+0MCvw6wWGfOov59znlz1KKEvG4GZQHA7MOA1lJG48JS/ESUcD1ORmR4S7fVJzlm4y6iMzKnltyh8cpBOoEbeJrKjfw6ls6uGCAJqOenFQiN+ZOU5JINnyJnBEvrsJMCBcPsYMYZrAiBaw31vwcapjLy4aUcLgy24wfbQ8ccsoD2Gon86SjUa4lZA/wu5RUKu7R4IR5ekm1rz+QTsMAFVWj2b8p4ALqCxukGzpYGpMstfw4+PFo/DQ8Cy1Y1gz57URgatf0NCKmO0VYfamRhUIcsv9Q928pBdRQ9SeCRyZs3E34Ohm0JhxNFFto+TGtjRVggmHDMATqh1MvtYeWKnHJ8g==
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|19110799012|39105399006|8060799015|25031999004|15080799012|24121999003|22091999003|24021099003|55001999006|37011999003|31061999003|25010399006|38102599003|4140399003|22141099003|440099028|3412199025|4302099013|10035399007|102099032|40105399003|1602099012;
x-microsoft-antispam-message-info:
 =?utf-8?B?ZjNHUnI3emVqUnZHMUcyeGljVnRxVEJjMW9zTFV1WlNTVGxHZHZmbDNWdjg3?=
 =?utf-8?B?Zm43aG1aaWxrWWZKalFrcDJMODVpN2JuSUVBdWJMTzc5dHorQXdpK0xWQ3po?=
 =?utf-8?B?Ym5jZUE1YnNsSUpONmphUFE5YS9KazJCcEhDRzBDdm1ZL0dzWTJxNnYvWG5B?=
 =?utf-8?B?cHJMWFdGdWdrNmZES2JFYSs0UTlaQjJLR045dnk2TG5iaTVkRGtHVFl2RFNo?=
 =?utf-8?B?WXIreVd5Z0N4Nm9PWnhGMDU5MDRzemxqL0d6K0F5ZFpWMDNOUUxKQWdsRGJF?=
 =?utf-8?B?SnhWZXlZRm1hc0E4R1JZMW9ZaGEwamU0MFErNDRiVkJVUXRkdGcybEZORHd3?=
 =?utf-8?B?VHU2V1Q4OUc3dkZuSTlETnNqSVpSeGZxOXNyUUtLazBGSDN0dmpLcHIrQXhO?=
 =?utf-8?B?b2JteFlVckxqMFJ4RzRaN2xFNUthWEpxV2hHUDd1YURGYTdRTUEweEt5ekZ1?=
 =?utf-8?B?US9wMWVXSzRSYmxLRHRGa1FBSDk5MGlkdXlCRVFNWU9Sc0NUeW5EM0hRQ0Vs?=
 =?utf-8?B?NzUzM0hPVWZCZDNYUG85NFpFckl5THlXWUxtYTlwdWtiOUJLRXlvVmFVcDNS?=
 =?utf-8?B?TkVCWWY1YmtuZzZCa1BLMnFreEtoeTJNVlBQT044SWxqSVFidExiVlR6cHdI?=
 =?utf-8?B?anRJejBtVHpiVGxwaU1tbmNrcnBNSVFIWDRwTTdJMVFoeitUdmhobysvZ29B?=
 =?utf-8?B?RHUva0NkSVdEdXZRQzVUWllKZzJuMFNLQWJJOFVQczc5N1gzNlRhR2hPOEVR?=
 =?utf-8?B?eEVRUk9XQU9rYVhzbEdKUi9VblJHWER1Mzc4M0lIZVltWm56WDZzMVkvZnJS?=
 =?utf-8?B?cU16TDlpM3BHa3VISG5obHgvTkx0UzNyZXg4c0s5Rm56Y24vQk5TUFZSamVV?=
 =?utf-8?B?cEVWeFAyUVYvVXFUbmZsL2dnQmxkTGxvaEk1TW5LVjVGY09MdnY0RldRWW1y?=
 =?utf-8?B?NDdqTjJPMFR1N2pPR2x5MmQ3Mm9KdE42Ukc1RDlvVGhSQXBrUkNiNlZDN0tZ?=
 =?utf-8?B?Q2VZV3FjWm1CQ0NIZmZjVlhFT05iOGRsYTBRblRPYWcxd2E5aStOcUo0YVNF?=
 =?utf-8?B?eEtkejRWN1dpK1ArcE53eDV0cVFhR0JBT001cWFWU2x3Ym1heXN1dEhxNHBU?=
 =?utf-8?B?UVJKUGNESzhGZnQ2cmpDUXFudEN2Sk1MRFpRSXV4M0M5UG8vd0U2M1JJMEoz?=
 =?utf-8?B?ZlVyOGgxSTQwOTRKTkEyQzRzR0lqaEdybldXZ1RMNmhYS2lrWmdNK09odFd0?=
 =?utf-8?B?c29QdmJ3TUxXTkgvWENBTDZQMnN1Ym1sbWtMV0lBQzRzamJOSzZDQ25MOXVP?=
 =?utf-8?B?ak55TTdsUnN3ZmJIQldUdzdHa3krZ08zemZYemVqNmFGYlpwTXFHV2xwb3pM?=
 =?utf-8?B?YW1VRTluNlhEZUZKQjdFQkRTN0R1Z290RTk2dFF1SFVKSzdlc2w1dzBwNFpG?=
 =?utf-8?B?NkZuYmU4Mk9YbHp0VnVXWGJoT1ozMXd0VW1JLzdLWThVQlRTcHp3aHZ0akIz?=
 =?utf-8?B?UXA5MjNWQ2JDb2FRUlJhR20zMk15UXlIdHR0dzhiN2JqQk92RXUzZ2hBY08w?=
 =?utf-8?Q?3TotY/PwQfqlIFdwCUpCLeR3fGnjyl4PzBehOK9CX24m16?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ejdhcDE3UTFrTkZIWjBic3pDMzJvY3VqR2xJSW5MckY5eVdUT2xBQU1IN0Vl?=
 =?utf-8?B?cHl6VEtIeUs1UUdkNUtacVJLTHNkVHR2ZFdxeDUrblI0bGF0U3dPVk44a21p?=
 =?utf-8?B?Sno2VURhOFdqNERsUm1Gay9ZKzI3TlZEcHUxL0lMWG5ZbHZlRG95a1FHYzNm?=
 =?utf-8?B?dW1uWGtVK0d5YURLWlNtUXAxdE5yck9oYWZINU9kd1laTi9rcDFYc0plMHBa?=
 =?utf-8?B?RWw4OGFvSENneTlwOFR0d2phTnY0VE82MlBxT3l3WkRMbjBxM2tLUEl3a3Nz?=
 =?utf-8?B?VnNEcHB5MHdUbE1wbGRrVmg5bUZlM3JRc3drVTBZbVNwY0o5SlVuM01lSjFQ?=
 =?utf-8?B?amt1N2RpWFh6U0R3QjBwNHNrS3NWV21peFJzbWZSdUhvdHNVUkx2QUNHdmVJ?=
 =?utf-8?B?Q1ZsUDJOZ3NHbFhOd3dRSlo0NHQwZ2ZXNFVoYjRuMU5rUlVEb1VyQXRTVDht?=
 =?utf-8?B?R1UrcUVVc2RtNkdNbENqLzZKdnZEdHcybXVrMUw3N0c0SVNzNnNMcDV1Mklo?=
 =?utf-8?B?SXo2aFNVUjBGeDNPRytiSlpqMkFuQk9ZR2lkenFoaHNQK3lXdk90UkZsZ1c5?=
 =?utf-8?B?b2JKMGV6VEVRa0xVMEt5b3dWRkp2c0wrMkVPcE1SN1hHQS82RnRqWVhwdW5Q?=
 =?utf-8?B?aW0xZzl0QkJTS0dMT2tUZCtGOStUUytncTdxaW1najRSc2RyOFF5dFhwLzdL?=
 =?utf-8?B?ZGk3VTdSU2g2NlFMdm1mdEh0cG56ZE50eWQxaW9zWFc5SmJVK1VUMkZxMDBy?=
 =?utf-8?B?YUNxVlcyNzkvd2txcWd0Kzd3Qm9DZ0FyRU5uZHFsWVpuanEyd25KVktYOURa?=
 =?utf-8?B?ckM4Q2FCZE93RWV1TnFWblU2V1BSRDl3UVBFWG9nZXdCbk9XY3lNZmFkMmZL?=
 =?utf-8?B?ckQvNE5lMHhJSjN1ZDhiWEdIMzNhNmpmN3hLUVdidEYxRUczR1daS2hlOVNY?=
 =?utf-8?B?QTlRM29QSkhaZmZvc3V2emJyTzg3YnZQQytSMmdEdE1rb0pncy84VElLOEsx?=
 =?utf-8?B?VFg4SGwxOGprT2ova21GamtzRFd1aDJGQ2VzWm5EMEROWGF4RHk4R3Axcjl2?=
 =?utf-8?B?RHl6K0IreGE0eHJ4VHp5eE82QTFQNVhvUXFCUFhSRkFtNVRFdWJtNjdnNlZ0?=
 =?utf-8?B?VjVYaG4wb0hMeUtvdUFIVXh6UnNhZ0h6YTN3dkJ5a0J1MWFKaTZUMWdZQkVW?=
 =?utf-8?B?L0N0a1ZyUnlMbEptNVo0a1JEMHZ1SmRMSVVmV3QyN0luK3h2bEtUbFZ5QnJI?=
 =?utf-8?B?d0p1dWxoNjZ6emlnQmRwdXRRSi9RcEcrS2RkVWMxeStSZ1hBaXVrellWL3Zs?=
 =?utf-8?B?YzlDSkdoQ0thWldwL1g5SlVLcWlGc1djeUVoM3F2MlZYV0NRRERtRmxzTVhQ?=
 =?utf-8?B?YUNZS1FkdnFtR1VnM0FKVjJkTDZoejZHUklOV1pUbjhENHF5QzZTZHNOQ09s?=
 =?utf-8?B?ajZvRC9oYUFCZDU1eHZicTEvZlZIQ2JjQ3Rqc1RrMjFSbUxFeUtLNUVsTnov?=
 =?utf-8?B?aG82S2p2ZUIyMXNlYVBXNDRkdnhvNjdzMUpQNHBTRER3dUo4dk8wV3dWb052?=
 =?utf-8?B?T0xXeFJaRDdIZnJoQjgxUjUrRHZNT0k0MVg5Ty85d3E1d05xVTllWThITVJz?=
 =?utf-8?B?UmIwR0ZJTXBlRys4UTJUUlpteW5ZSTlEa2xIRENXb3prUzB6TWRCbzQ1N1F1?=
 =?utf-8?B?RjM0NGNMRnM3ODFqMko4c1R4Q0RENjVkekdTemhZcjVBb0JlV2Y4aHhvV0V0?=
 =?utf-8?B?ZkoxK2dKNzkvUFBEeXVSS2thQ29ZYjhYR0hta2xRODBkRmUxTXZQeGMzRWhH?=
 =?utf-8?B?Z2lUNkNoS2NrL0VqOEVhWlJQOE1XOUg5c0dXZ2xzQWtRSEJNRnRvOWVIbHo0?=
 =?utf-8?Q?cNlVNUS+a76c6?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <31F331DDBFD4BC419EEC65A47F96D73F@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 07df2a31-fdf1-4928-6b0c-08df60ecdcea
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 12:04:14.4327
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P194MB1108

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMDI6MTQ6MTdBTSArMDAwMCwgc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyB3cm90ZToNCj4gRG9lcyBjYWxsaW5nIG5ldGRldl9yc3Nfa2V5X2ZpbGwoKSBoZXJl
IGV4cG9zZSB0aGUgaG9zdC13aWRlIG5ldGRldl9yc3Nfa2V5DQo+IHRvIHVudHJ1c3RlZCBndWVz
dCBWTXM/DQoNClllcy4gVGhlIFJGQyByYWlzZWQgdGhpcyBhcyBhbiBvcGVuIHF1ZXN0aW9uOyBh
IHBlci1kZXZpY2Uga2V5IGF2b2lkcw0KaXQgYW5kIGNvc3RzIG5vdGhpbmcsIHNvIHYyIGRvZXMg
dGhhdC4NCg0KPiBEb2VzIHRoZSBuZXRkZXZfcnNzX2tleV9maWxsKCkgcXVldWUtc3ByZWFkaW5n
IGZpeHVwIGNhbmNlbCBvdXQgd2hlbg0KPiByeF9oYXNoX3N5bW1ldHJpYyBpcyBzZXQgdG8gMT8N
Cg0KSSByZXByb2R1Y2VkIHRoaXMgaW4gYSB1c2Vyc3BhY2UgbW9kZWwgb2YgdGhlIFRvZXBsaXR6
IGhhc2gsIHVzaW5nIHRoZQ0KcmVhbCBuZXRkZXZfcnNzX2tleV9maWxsKCkgZml4dXAgYW5kIHRo
ZSBPUi9YT1IgaW5wdXQgbGF5b3V0IHRoYXQNClJYSF9YRlJNX1NZTV9PUl9YT1IgZG9jdW1lbnRz
ICh0aGUgZXhhY3QgbWx4NSBmaWVsZCBsYXlvdXQgaXMgbm90DQpwdWJsaWMpLiBXaXRoIDIgcXVl
dWVzLCBhbGwgMjAgZml4ZWQtdXAga2V5cyBJIHRyaWVkIHB1dCBldmVyeQ0KKDJrLCAyayArIDEp
IHNvdXJjZS1wb3J0IHBhaXIgaW4gdGhlIHNhbWUgcXVldWUuIFBsYWluIHJhbmRvbSBrZXlzDQph
cmUgYWxsLW9yLW5vdGhpbmcgcGVyIGtleSwgYWJvdXQgaGFsZiBlYWNoIHdheS4gVGhlIGNvbW1p
dCBtZXNzYWdlDQpjbGFpbSB3YXMgd3JvbmcgZm9yIHRoaXMgVElSLg0KDQp2MiBkcm9wcyBuZXRk
ZXZfcnNzX2tleV9maWxsKCkgYW5kIGZpbGxzIGEgNDAtYnl0ZSBrZXkgcGVyIGRldmljZSB3aXRo
DQpnZXRfcmFuZG9tX2J5dGVzKCkgaW4gbWx4NV92ZHBhX2Rldl9hZGQoKS4gVGhlIGtleSBpcyBr
ZXB0IGluIHN0cnVjdA0KbWx4NV92ZHBhX25ldCwgc28gaXQgc3Vydml2ZXMgVElSIHRlYXJkb3du
IGFuZCByZWNyZWF0aW9uLiB2MiBpcw0KcG9zdGVkIGFzIGEgbmV3IHRocmVhZDoNCmh0dHBzOi8v
cGF0Y2gubXNnaWQubGluay8yMDI2MTIyMy1iNC12ZHBhLXJzcy1rZXktdjItMS00N2Y1YmZkMjY4
MzJAamFtZXNzYXd5ZXIuY28udWsNCg0KVGhhbmtzIGZvciBib3RoIGNhdGNoZXMuDQo=
