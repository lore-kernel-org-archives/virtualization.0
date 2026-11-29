Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795934086;
	b=LZgCxv8mllJrlpcX8rGT5aAKiXOLAxyYVFL6yFJdLvARd9U0BIUF4F3EYakWyVxiRNSx
	 XNipR2/KvOnwpZqV7KA0M2EgCRKW+k2lF6ytNsH1TBWOH/y7rKA5DRdgAQUh8U4xIOKur
	 tYHhGpqclFvLxzOk+cxk5gL7qojEuR7rEjUMbZ5Yo8cummpJH7pgoczwQIxtDDO/QfFKs
	 +1iT3fmy1Ewqf+tdXxb3sMCsGRZiW22aYafWYltXscvSkJ0721O92U74S1BjoAfrvdDk5
	 LnsYzHQE87VJXegnoN99X0s2HM03GAsRx1qm4hBv3IZLsX2lpeT1KFiz3q3Ntd03uOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934086;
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
	bh=FewuhQNnW1rZs9xbz9klrbw773IZ6tNt8VcdSnpnlgs=;
	b=u9Zj0+D7tsZH6zfISEFN6sHMp4n0gaDMGZqmDjl7z+X/rVjJLpJoQPqOWs7qIh+BVYgS
	 fOodcUSh6SFrje4aarTVdGP6rleeiq+ayAY9k8ezENIiX5v8XAvaS0VVKKlL/12jn8UVu
	 8OBoUfKsSiJCpQ+sWapiuk5J6/dImHHPBDa18994ZohLFS7kz8CFczhu78CEbcxlfF356
	 P7ZKek2Vl2vbckGtpECDP+CtlOM3kBVovlV2CGU/cgj2/dS7qQ3y0fElQzriSWRqiNd2i
	 Id2rS5jnBZoiGjbf7rqGzPYzj9EEl1cIqYp5pYQHtscby5v6eEhq4zQ1vU2kyCkJAuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="Bw/C+fJv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.28
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011028.outbound.protection.outlook.com [52.103.66.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45008606A31C
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 06:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45008606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Bw/C+fJv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GkiRBShOuZR0jbUKPMyY2HUcOF6TL6GkoulYALXWg1609d+/PN6p6LBYRXqvENx5BqtxMuJWgWndNuY+I/S77wdkByodTCpmS7IZM8JoLOalHfMu/+ACZC6e1Ku4Pt//YGFQWNJvddBzOv8GRfOWj6e3tXurXOlM1RhcIZx+QmmFlXDhdL+OSziVUO9onMWGQ2zNLA0nChtEqh1nhWHURNeyVVTZIuBQl13sFrEn36NthwVomLXl1zHs8euWtahSjbes22wzsMX2jch9p1xW1rEzgZX8mLo1kISHTm0RwAxOjHWLQQjmyOm5eA2/cmHDGu+dMIMjkVGKShWpdTgspg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FewuhQNnW1rZs9xbz9klrbw773IZ6tNt8VcdSnpnlgs=;
 b=vLCO4Ot4BHyqzuaIEY4u9xV+9c/Z8Yrn8so4sk7JAZknZ+7VTBeZLS+44ounypfs7ezoFELYYfSX8PW/yu1FynrdN/cP27TjY0iqn5OgzAKN/UWrHxv7qKoaDm+G6IhFUjBinhD6Rbr+ZCp9Z+ZPp7OKMRyra0sJNp76zkHfMqs3e2Lw2nbCtYfzpeMqzE1EXHQHxGffmxUoHyADjLQKuJsOH8LTq0kGNil37EUmIv4RXbd3XoxV759XcNIrDnN34WpJAGRRSUfSrJd9SV8091oDHcQgkOK9dlxJS2u7n2B/6Cx5RgPLxRWbAsz6WSjvIJktzIgF8X3w0nrHoAcB2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FewuhQNnW1rZs9xbz9klrbw773IZ6tNt8VcdSnpnlgs=;
 b=Bw/C+fJvKfoGmF7XrOWBnV0XE2Bgi3u/f23rHZywhkLDYPRNA+oyJy1vAQOVGofpEsAA0qFovchJR907P4d+nwEKnqvUQaT24YO6CDXw9qIaPUEn7Ku1oMWuqvyvkrEaP2pUi5f4coAS/QrxzhIssLteR8q8gscc+XhYXvY3QY6+jwCK9optVhcAUyKNwF74zQfpjy7jBIXELtjopoLLF/ZfUGYyWDRCz8LlXJO6Yx/HYqmYB8JPSGocu+l3G6eB6X94MLO/yIzAuXRNLOhNo5ORdGxL6YuybE6nqC2+Q2H6cIYReqM6s7aW7Gyt3jykQzpgRUVJDWsLtRnMRDuuMw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSCPR01MB12914.jpnprd01.prod.outlook.com (2603:1096:604:33a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 06:34:43 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 06:34:42 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH net 2/2] vsock/test: add stream MSG_WAITALL receive timeout
	 test
Message-ID:
 <OS3PR01MB10251E7062350DB14CC65CD84E74F2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>
Cc: "Ruide Cao" <caoruide123@gmail.com>, "Ren Wei" <weir@nebusec.ai>, 
	"Stefano Garzarella" <sgarzare@redhat.com>
In-Reply-To: <503c1d5538f5b41f8eda756f5ea4491f0bd44518.1795591531.git.caoruide123@gmail.com>
References: <503c1d5538f5b41f8eda756f5ea4491f0bd44518.1795591531.git.caoruide123@gmail.com>
Date: Sun, 29 Nov 2026 06:34:37 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0028.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:5::8)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <b7fbf5a8-976a-49cd-b373-17830078e6d4@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSCPR01MB12914:EE_
X-MS-Office365-Filtering-Correlation-Id: 9690f019-70e3-4968-0eef-08df4de2da1c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|5072599009|24121999003|22091999003|6090799003|23021999003|25010399006|25031999004|19110799012|8060799015|24021099003|55001999006|51005399006|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?REw0WVArMzN0QWNRbERNWTJ5YitzQjdSSHdEYzZtVk1XaHY5WlVYVkpkNHZo?=
 =?utf-8?B?QWhKZFhSUnBUUzB3UEVCZXNCV0VVYW9TMWFEUzgzYWFIMkRCRHNFQmlPTFNl?=
 =?utf-8?B?ZXIzZEFjNHRXYld4eStUd1VuMC9rRittcUxER2E2bGFhRk1RQmQ1Y2lOcXZZ?=
 =?utf-8?B?ZHMwS2lpNnpGdUJkYUZJY2dsY3lQem95ckQ1VXg2VlpDU3ZCaFhyNGF6TS9I?=
 =?utf-8?B?MUhZSWhlcmE5WmpmR0xISXc4NEJYeGpmZTd6TmZvbTYyWGY4VHNQOXpRRzcx?=
 =?utf-8?B?Z09hcitBMGFORWU1RXI0ZHRIQ3RDS29CenJPb3oyT2p0VzRBU0FEb0p2MkIw?=
 =?utf-8?B?eFJSdDJBN2tUSjE2MFZGQnVrc2VyZlZDbzAxMFdVdmI4R1FBS045eUtpamIy?=
 =?utf-8?B?ekFNd3dxd2lMSlJydGRiZzdnTCtubk4rYmNlaWl6TnZSQ0E2azVsdVRnQjNh?=
 =?utf-8?B?L0lRMUE4d2JYQ1dSQWdYL2ZDclFwOWZMRnJ4TDF5b0hoTGlSZU1jWVEyZTY0?=
 =?utf-8?B?eDN6U0xQaytQWGFLcjM4SnZwM3BGMUdDR1Z6ZnhXb29vQUNQUHlKWjcvQ1Z6?=
 =?utf-8?B?ZFdKUDZuWG9WS01NVFhUUEpUd3h2MDhPS0Z2RC9kR0dUUDZRZWhXeDZwUStU?=
 =?utf-8?B?U3VvSWZKTWlPTWlVaVFtZnpzcXI4UkpDY05UTUxPUTR3eE5KTmplZjhRNzNz?=
 =?utf-8?B?MlFMWHVCRWtGWWdpQTlSREVWeENCeUhyZDNmVkRKQXYxSWh5c0x5UEdMVmNS?=
 =?utf-8?B?Y05OTTJoMFROUjJjendxRHZlVDU2Q2dVSExHeVlaVW9DZkxRdEJKU2lSTkdz?=
 =?utf-8?B?anhOUzFITVBieGFBNElrTWFveVRuWWMxK3kzN0RIREdJWnpNM1g4SjNHU25H?=
 =?utf-8?B?anNwUXBFL0ZuQmxuWTk3SnYzVXNBOWVka0dJSER0L1lzZzQ4eTlMNS9kS2Ji?=
 =?utf-8?B?RTkyeUI3amJybVVidEpzTzBQdmQ0OEFFenFFbkMxbmRJMy9zM3dQVlZIVFho?=
 =?utf-8?B?RTAxWnEzTHJseW0vVUpsT2NEeGRNb1VESVZaMU8ybUVBN20rTUZkenprcVJk?=
 =?utf-8?B?dTUzaGwxYlFaczVKSWZMOGVlMzdPT1gzK1NxWVlxNStKZGFKOUxPVElyQUFD?=
 =?utf-8?B?dnZzU1Y2TXUvZjlwbmoveHJCNHlqdmxhQVZnRzNEaEVvZG1QQW5uelZodmVJ?=
 =?utf-8?B?ZjVtbDBIa1JRcS9zTVhyYnVtTzhDdURERDg0L3JybU94Rm9FUkpYNUM4eHl2?=
 =?utf-8?B?Z2M0eFovM1I1dUkrRXRZUHNINFRZVWVNQ0pzbVpwb2lhTHlXelg5RnNJYyt4?=
 =?utf-8?B?RTFiYVhmM2o2L1pLQmNJSW9nYUFVUE45aVQrdW1oOWQvZFpybTEvVE9ldHhr?=
 =?utf-8?B?Q3EwQkpPazJEdmErVHFhdTlGYVBPQ1ROd0w1OUJNbHdQS2JPMDBpb25zbG9t?=
 =?utf-8?B?RTUraE9LSDRSYTNDMGhBVDEzOStTRHFUWkhNMzh4NUtwWVNjWXMwS01Zbmc4?=
 =?utf-8?Q?S2XNAY=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dklMbGZtQTRTOEpuSGdKTFlRNzBqb0VNdytRWFc5dStjUlM5MEtmaDAwNVFh?=
 =?utf-8?B?QkVrZmcrZDFkNTRuSnh1QkJnQ1pDSEtydGhkZ0Jwa3dpNkp6VGRnY1NvdVV5?=
 =?utf-8?B?bTZqNks1dmhnTVVUZFlRdDc5WEhkMXA3eTBURmlweURhOXAyNWtEaEE0Q3ZL?=
 =?utf-8?B?VDBoMjRyVzBuNTN6SWlVQWhZQkRnTndzalppQWNDZSs0cjN4MW91L2xjRVVV?=
 =?utf-8?B?OTZmSCtTM1RBZHczK0pPYUs5cXBMbUJWdEpHNFg4bWJGb0RvcDF1RUJXMmhN?=
 =?utf-8?B?RjRKWFJ6bythamkzcUY1SVoyQjllckw0V01seTl3MUx0emdQVGdCUEJyc2dP?=
 =?utf-8?B?bTVDT09qMHBZNVhaTDIrRkJxakZMVk1vdWVLZDVmeXh3eTh1Vi9QdE5vK1M3?=
 =?utf-8?B?R1o1d2NEM292dCtYZ0hMNmxnSUwzRlJDc05IWHYwVG9DZU96N3lqRHk5Yks2?=
 =?utf-8?B?THRWK1U4VlUxMlVvOWE0VFFoaTBxVnUvVmxqeGNPVTZHT1l0WS9pNGhWU29Q?=
 =?utf-8?B?OW50RVlNYmdEZEQrTVBpU0Z0ZVZNakYrN1drdXh3U2dUMXREbGp2YW5iSk9K?=
 =?utf-8?B?Sy9mbENDd0xhQ3YvRjlLSVFrU0JjdXNCUWNKUlpEeVVaOGhKRVR5Qk5ReWQz?=
 =?utf-8?B?QlU4NnZ6WU5aWDM4TjZHVUJPQWp6bGRkNEVwSlZTaGJXN2hqMEhzMjRtY1Ey?=
 =?utf-8?B?aFRmUlVkNHhBYkVYRXV0dS9jbEo0Si9UeVZMU2dTVU5mVERtVDZ0VkpCVy8z?=
 =?utf-8?B?T3Z0SjJNQnpLTk93cVRNMjZibDBUV3VtMjVoM0lHMkFTYmxWbVlBMVg3bW1K?=
 =?utf-8?B?SU8zSzZ4cEFEbmZ1cWRXcXFWQiswcXRNcTFEbitSUkNuVGJyaUtNcmhUcWo1?=
 =?utf-8?B?ZFdBQks1QjQzOUhraVFkVkR6dzA1ZmhBbis1WHFxMXB4R09sZ1BkWkJqdTRN?=
 =?utf-8?B?SGE4S0lKMnd4dmJzdVZFL3lNL2NaSW4zeW94ZVNRd2l3R1RscGYxN3NKTVR6?=
 =?utf-8?B?VGRLcWlxZmtuSFVFclMzM1hiMllSMDA2YllEWXlPUjBJempZV1czRStlRTFa?=
 =?utf-8?B?bDNSQUFSYUZwcW95czgzU3g1UHZ3alU5QkF6SGw5a2puUjVzZDIxRVl5ZEsz?=
 =?utf-8?B?YjY5bUNPZ1BLT284QnFkcVgxZ2k2MkRlbjkzd2VGMThlWFFEWGlJeUtLOWZi?=
 =?utf-8?B?UjhWYWxHdmhMUm9uTlZLVXBia3pUVlRzZ0UyQkpZWi8xak9peGMzRVUyKzhs?=
 =?utf-8?B?aWNITDdyMXFDZEcvbGNvL1BFcnowK0RaZjBtYk1YSDhJZFR3NUFxMGp0T05V?=
 =?utf-8?B?eHJSRHlHL21jQWk5S050dUJ1cmQwbHhSYThkai94c0t2NVVHTmdPZFhqUEl4?=
 =?utf-8?B?bENCSGx3dWRoTW5pY2VTbE9kWFZUTE8zU1dwZGxzRGxlL2l6M2ZvY0Y4bFc2?=
 =?utf-8?B?V0w4NGFUQ0lmbVMxMzl4dWdncWJNTVZGTlRFbnlOWlN3ajR6aHJFdjZnTWh5?=
 =?utf-8?B?S0NsbXorYkRrMG9SYkxEUm5TQVhEMGxHSUtIMFdWOHNuMUxNMC8ybUlSQW1t?=
 =?utf-8?B?cjd3OWlxUFkvYys3NS9DK1JCWDUxMThSWGdqb2s4M09SUG5yV2tYMXZCd0tm?=
 =?utf-8?B?SzRvaVNoTTJpTU5MSFhVb2JjY29rTmNRQzRQNEpobUdZdzUrcWc4Sm5aY3p2?=
 =?utf-8?B?M0RGQ2EwZGgzWlFQR3NMWmlrYUtralhuMkptWUg5TlBQbnhHSUFkdUxrdEk3?=
 =?utf-8?B?RVRJR0l0U2tPcXpvTC9mN2l5MVEzb05iTEpidURRb3pObzc4SnhMRkowb2Jr?=
 =?utf-8?B?K0YzWTVNRlF4ZEh4ZnJVMC9BSEZLTGdoc1Z6NTJZbVBNck1EQjMvU2trQkpi?=
 =?utf-8?Q?Drwtl2yWsa/oW?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 9690f019-70e3-4968-0eef-08df4de2da1c
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 06:34:42.8870
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB12914

> +	if (read_ns >= 2ULL * NSEC_PER_SEC * RCVTIMEO_TIMEOUT_SEC) {

What if the sender gets delayed?

800ms is the requested sleep, not a guarantee that the sender gets
scheduled in 800ms.

Say the first byte arrives at 0.8s and the second gets delayed by
300ms. The broken kernel times out at 1.8s with one byte read, and
the test happily passes :(

