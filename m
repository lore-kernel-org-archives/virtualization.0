Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798133175;
	b=PNnvjiMmuLJrUL92T4RlTAgCuZBd/gdFWbS5SVImCIDnf/t2ojxrqDYvUYnSWHSxp4ef
	 45ZdpQKxGna42kO68Khw3EFazGNADgxPweVl1Ykibxfrw9dX/eqYtbIUwX6cByeKOMUki
	 TXXUzOHmPmdhV9gWITOEEwn+cBjjTXVrj1o0lO6MCxX4s4szcObjqlYPVJC9xyTEhzfiX
	 UO7v8fevna5lwBrXcsldWIRLQf+KbbLufOF5lIZfdbwF46vp1H5xdDK5hIRE0yO/iS6rw
	 AEU5XzxEbY0cYevNtv2ZgBlSoOmUOXWxcfJxGsQEdTRNQbCDNTPSltTHZVsk9D+Sz0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133175;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=D/iUZFPbqYX0l+UjyJc96pA8C+ES/pYasalkKnLLCbc=;
	b=hDwR/mJrr59Hit5zGPsFWAhfos8+MAmHfVRTxRGG5RBjCIt26+Z3SMJzt3/2R5HWdTsD
	 xxPxynqs8o739ka5djDmcz6li/eY7n0XKj1tciSgHrqRuoSksInfAKef8tw/KGmEFb6d6
	 v1Z8XtBGzQSpQ/8AJ0EEsgxRJf9w4QU+AWWzu+72Rf/2ESqFGG7wUOI7t2UN/JgfLherH
	 sZ8sFYuXS/yry7kFCM/73Lv+7JR0HIxs6Z8LntkH38WUoMPUvWnfYLQcsL9/nykCmqjcq
	 d/krgPxHgtk+GLlfCemQtB8/ltMpLj97X8VRHOt7AWrFJO0M2fW1DcH5es6MlWjihYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=jkJQ8fG8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.5
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010005.outbound.protection.outlook.com [52.103.43.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2951A606A324
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 17:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2951A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=jkJQ8fG8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZU4xv3m6cxfGcSl6imdNUxpDLm98B6h8RHdmKoIO/8eMJtFxvpWnH9Im/kamMHPrOHhMriW3l/q9rwHIGhfH/xGwRTxt+/0BdYJtNsEI/WfWkYwz3cn1fKWXdSmsxBETgeeYKBaJqhZ+j7ZUBzENCwxnXW67mDtt87rNPw3QSmTSlqZJZDc2F//nfyv5dUxhuQs1QT2YA8WqMX1eCXRX3vCvso4kZ8sKS2cQn3NXxejbWMscBAbfLkXAOtNxVHRmRVXg6T1haocRx7gBBMdaGkjsEtrQgk0jHRFc2sZy7NWd92NcxqR6P/rY8nVofBnK0y4jkDybKh4A6Ftq+fjYgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D/iUZFPbqYX0l+UjyJc96pA8C+ES/pYasalkKnLLCbc=;
 b=uRZk7qHpWD+tDwUTozL9te/vK3FU6Hc1ZxLz1TaxQz6r2zIi4ktNDF3JvYGHurrwYJjTou0x5Xh2WryzqalubiVXEw3EVH5CFfsU4/W3S7+MYe4RoEKpHrXewTkOhQstMFu2XXgbAbadBBgmaXIyrIF8VzA5xEu/ZEfTwqA1ahLEv44NXsqN06wIdnYcalyQzOtyLccCJq1uBZde2YLC3PDESa6L87zVa6A4wXOwBFlJMJS3x3ztqHLkWYNmYw2qGeeblY8QPJuIM64/hrd/5CgnL29aNtPja5tlV0Kia3yVNsmCJemgRz8ugM52aEtjzrqw0+iovRVw5ydmkWXFvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D/iUZFPbqYX0l+UjyJc96pA8C+ES/pYasalkKnLLCbc=;
 b=jkJQ8fG8loWJo650tqAJHqsxTfUeewMAnM6iuC0oDSra03mB8kF2z0nPCwdSrhc10GkG3xu0+JL5jtmkHlHTLUOjrZ7WMVknOSrhcGkWiDap8iocpfS2WpecZCXn8spi6N0dvzWWkcspII2Ynu6vApYeO6c5nKQwiSEK9BNsdoHxnRf7HQ22eBS4J8X13ugY9tcGuAQZWFscDh8nDj3KzSYgUHut83qNHb9CGd5ZUDiCIa5dxsU0rXr/EnhcQxGMnYG4NKl7e7x4FnGIOjgWBATgHXTGTScpwfrukQIclZZnqrpqbb7iATnPjuUPtA5GUpv7t9lcI8ukEKi6NHBj1Q==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS3PR01MB9675.jpnprd01.prod.outlook.com (2603:1096:604:1e9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Thu, 24 Dec
 2026 17:26:09 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:26:09 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] virtio-net: ignore announce requests without GUEST_ANNOUNCE
Message-ID:
 <OS3PR01MB10251806392B7804CF2CB38F5E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Mingshu Liu" <17868388227@163.com>
Cc: <mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>, <xuanzhuo@linux.alibaba.com>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, 
	<byu@xidian.edu.cn>, "Mingshu Liu" <26031212613@stu.xidian.edu.cn>
In-Reply-To: <20261224154417.75606-1-17868388227@163.com>
References: <20261224154417.75606-1-17868388227@163.com>
Date: Thu, 24 Dec 2026 17:26:03 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0015.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::13) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <6cd051e5-fc04-431f-9a3f-d96bd50d96a8@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS3PR01MB9675:EE_
X-MS-Office365-Filtering-Correlation-Id: 19d887da-c1d5-4567-6267-08df61e2ff8a
X-MS-Exchange-SLBlob-MailProps:
	a+H6FLLcF3oArmUeIqZHaFYD1WEyA+laoJYTei3FTSzjyb2bgSBJT95pjAiOr9f99fvZR3EObwPS6IOpzIXlVC4k7j3lbSbZWHP8Mpcp94u+80d53vK3mM/vlIOTAMfZjZ6n1ou5a36BuMU9I+Rje7idXxyATBEs2luqYF6tRdG31Li1UdomHqKVBAnQu6PC2X+b+LczAcEk3RHiBdyLTjzBeN8nAYVB1AR4sk4ZVklyVbpxhST2vt1a3I8eNZIEHBEhPE18P10yf6s1eCvPa6e/r23Udyz5D8/HffR5yLXerEQKhUOM2jgxwXwmoO6IQqtDKslD9zOihLSQw67k36v3giVyT6BLIc6IKUaCsB/KIF0PtZWXB75Vdg/YxUhmfvOxhe8Lb+nkx9P383CnsDpjE2+8mVe3MacKY2NcbjhJdyXw07UvKrqtOGfT8Sl0ChlvbTkW7/RnA35tgXLmwRB57sjs96X/1yNN5WPt01/WLR7jSGbuFn7m0njQEiEkI8ziMS5NmSe0B8bstVqOf2U8Zaoc1hWUAdwm7bES62FInAt8gZE6nPE9a7yfntmvWZSTL72qLTsE8CGlJ/NL+jbkiew9ecedaXGmnClHl9M8oAp9WFgz+x/EC5FaDjBiPT4lgwcaLvY+nQweFb+SSlG8EhYeoQESO40Tv9p45dzv6JweWqK4Cug0Dp1YPTDv9yrVUTK/BjLoApDZIJ4MqLgZJsl5HNZ7QtmR1Q67ZrfpIPFpeEJ6/Nu3y/x4DUkp1mzEqYzPu3v+1ucOSw5Me0HieEGw6dEPZwi9rz6LqrHv0CvtmDVmNaxrUQlLZSrR
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25031999004|12121999013|22091999003|15080799012|55001999006|24021099003|23021999003|24121999003|5072599009|25010399006|4140399003|41001999006|19110799012|8060799015|6090799003|51005399006|261223233016899003|12091999003|40105399003|1602099012|56899033|4302099013|440099028|3412199025|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Ujhtcmx4TVFlV0k5NGZIVy91VUNXanVSUnRaMXZMUzVMd2czbGMxVGJzcTcz?=
 =?utf-8?B?cW1nVGk1aUFUSWgvRGh5MXR1eHQxNkdRK0piWWxGNXVRbU9scExXMUd5bWhI?=
 =?utf-8?B?dnB4c0lFeXNSZ0hLV1o5dXFoallTcHlIMm9sbFVsRGdtTk9OWFNWMUJCOHNv?=
 =?utf-8?B?OGZGVjdhbkhDUFRhK1NLOTZkSW9GYVdnVkxRdTU2WkNnNTZrSS81Qm9UbG8r?=
 =?utf-8?B?aXAzSGt4UTNKWjZCVjZMYnhMV1h4enk2VWVyV1RYamxTcGY0M01HSzRPMVdU?=
 =?utf-8?B?dEN0UW5FdE1oaVg3ajlCWTdPUElhaHdVR3ZyZkhjS1lCeitqRXVSRnIxWmpy?=
 =?utf-8?B?Q1ZUYUFuem9rS3AxdjY4Smp5dmdIcU83MEV4aXZMdDJZcmlad20zcGVvSXU0?=
 =?utf-8?B?enpYRE15ckhrcnpGbElNOFpGcU5xMUJZRGpGbDdDWU1oQ291RzZkalg1SFZv?=
 =?utf-8?B?dTk5YzlncWJiYVdmdFYvbmRZNjBDOHlJTkFEb1poVXBmTUtlaDNnNGV0Slgx?=
 =?utf-8?B?RXIwbmtLNmNsSDVCRkNsVHJseEhaS0NZTXJKdGpvYXpuZ1hNelhlOG96UDBG?=
 =?utf-8?B?d29jOXAremg2YzV5WjJWT3oxN21WRDl4SkVpK0NXV3orY3Q2c09kQ1pMUnhw?=
 =?utf-8?B?TUZpcVUvL21ZU3FGNUo0c3loamZCYlVBUEl5dzFzL0Z0cDNDZ2tIb0VSK0pU?=
 =?utf-8?B?clAwdnBlQXlWcU5VcnhwSEU3azgvWTRwYWF4MnhaelJxTml2RkcyTXBHU0ll?=
 =?utf-8?B?ckhab0w1bEZoN0NsZkxydU9EMGZxbVVhMHprWGg5UlM2a2poaFI0SWdNeHVS?=
 =?utf-8?B?UUxrZWlpTlFmUnROcFNpRGc1TkI1aUU5b0JNM2tONTlPN0pIZDdoWU12aVV4?=
 =?utf-8?B?amdwbm0xVU9ZYmtyczluR28zZkRqcjhnbW5QdEhVdGYzUmcyZk9IU3ZKQXdM?=
 =?utf-8?B?Qk9oZnA2MHZTRlZUTGg5YnJPVDU4WFAzYmZXNzNCYy9PV0hPa2Y4dXZNa2pV?=
 =?utf-8?B?Q1dBUXJ0ZUNYRWUyK3UzNkQ2aC9zR0xsRDAxNk5DQ3pyb1MxQ05wbjdtU2Vo?=
 =?utf-8?B?TFBVL04vdFprMmtLMURGS0YydkJEWTNlVzNRWlN1d3k5VUVjckR5eUkxY001?=
 =?utf-8?B?MURFSitoNTFCRytBRVdPWmY1dmdranFIaFhNNS9NalVtaW1LTXgxZUp6VnhO?=
 =?utf-8?B?UXJLZTA1OU9WVnppdmJydFU2RWpJcDkxMGlmUTRSRkdoK2FsbXQySGVBS3VV?=
 =?utf-8?B?L2ZlRGFaeTZVakVER3pkbkVDVFE0UTgySEFxRldRblFwYS8yT1FjdVZNeVdx?=
 =?utf-8?B?b1ZmOEo2OC9DemJqQ3hEODZwYTh1aXJaVjVNK1dsZDFQR0lINnZTREZtY0Nl?=
 =?utf-8?B?RXNzZm9TWXVvMWR2V09rY3J3UGVVYU5lMUh2RSsycDYzL2JOcXJueHlXV3Fw?=
 =?utf-8?B?YU1aYkdBc0NnQnVVcyttZXFtdkZVdElCcmRPeW9scFJXalVEanVTeVJOaWcz?=
 =?utf-8?B?cmIvMU5mdGVLdmJNUmhXS1JSSDJqejZSZ3pnRSt5cUhyU1QreVpyL1FiL2Q1?=
 =?utf-8?B?ZEFEQVNRSk9JNEI5Si9vNWRjVktDU3BNcjRlMlBrNkFXWDFxd1NUUlVCK1Qz?=
 =?utf-8?Q?slcjILUhJbO4mNS9ry3m/iqH/42WKHQppDZ8B5KqYFjo=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmw5cVlDQ0JUUHdlZEJkVGF1QUV0K0U2NFZqZk5ZaHBpKzFEZFhTZUhka2Zi?=
 =?utf-8?B?aG9pcXZvbmU2R1hjQXpFZ09vcEF6NUdQcHZxcnh0SDl5MmRIeVUwb0pGL0pK?=
 =?utf-8?B?b0Y5OEdoS2hyQjZCK2NtRDRFOUowdGxCY29sTEFpNTBveW1EelVYLzhJZkNo?=
 =?utf-8?B?dW9FZFhOUGNtUXNKeVhvamJHellqaTNjZEhreGtYU2orZWQrTE9EUGpQbXpZ?=
 =?utf-8?B?M3l2MC9obldPUGZGQkh4S3dTQlVwV0FHd0hpRzRETTd5aVlMVXBaUUEwcXdQ?=
 =?utf-8?B?RlRRMmpHd2cxaFhjbExCWmZERkMxbDFnTVJIbzlGMXN0c0xWZXEwYTgvb3d3?=
 =?utf-8?B?clFWbmhISmpmZktoRm8yNzNtSnRBZlc3YWQrS1dQcU1RV1BWQzRSNjBMTURP?=
 =?utf-8?B?Ly9VWXN3VC9ZSnJLbFoxM25LWmUxd2dRNWp3bFRvejdZVjV5VnQ4Q1hqcHpx?=
 =?utf-8?B?QzBmU212OEtUTlRQT2NuOVAyd0xZRHNaakhXYjFZejVrb01zTDVFM2hHL2hq?=
 =?utf-8?B?N1I0cm5aZG5obWZValBvYURTRXVrSG9rZVBOT0M5OW1FdFA5Zy9Bc294WHVL?=
 =?utf-8?B?bHZ3dit4SUIzV1VHYVYwenVIRWdjMXZmUzlJZUZWZitGTjZEVVc3bjY0ekVp?=
 =?utf-8?B?dDhsWGl5MU9nb1VIamNtNnZ6TXpKQlN4ZkhvTy9kbU02R1dwcTlpSFpDYVZK?=
 =?utf-8?B?aFRnNjBicUVUa0pMRHdScVFSdzVYMlRqV1FTTXEyMFRVTHEzNjdFRlZCMWJy?=
 =?utf-8?B?cFNxQzNQRzVPQlg0NUp3NXJjQWJObTRxaFpzRHpUbjZMbmRZQm5tVUJ1bkJi?=
 =?utf-8?B?b1JhZFNLTkxRU1J6dWZIcCtjOVdpOXd5TUxBTmdnUFN2b1ZXOXRBU2o1TTRk?=
 =?utf-8?B?QWp2SDhYMTBxd1Ezb2xueVJtcDA3T0lRUmdiNlRDVUpjM2krWlZBbEsrZ0ZH?=
 =?utf-8?B?TnFJeVdERUg0QlF1TGNpcXdNeE5RZURoaUhhQ2ZxVEoxZ3NoMmZ6S0gvbDZx?=
 =?utf-8?B?emNPNGZyUXpERHplTU12Tm1IOFJ3ZVdEeXlTR3JjNXNveGgyYk10a3QwRjlR?=
 =?utf-8?B?UUVHb25IWnJYR1BtSXZ6UThmSGxTUGJ0UFFkS0VheWQwY3FHZ2s0WGlEV3Bo?=
 =?utf-8?B?c3JZbU9CQUxHQnhXNXU1UmJsS0ZnajBaMjJxbHl3QTRjbVIwLzlYVVArNXlq?=
 =?utf-8?B?d3BhOGowQ21sbi8zMFNiZWtkREdMQ2ZlM3FpK1kvS0RESnR4Ymw0ZjVzS1Vt?=
 =?utf-8?B?VERDbEs5cVg2b2wvYkprYmVtTENKUyt2bFVONi8wazRYSEViakxmVktyU2Z0?=
 =?utf-8?B?Y0Q5blFYNzQvWHlQWXQyRzV6MVJkbU1nSEM5YVYvT0tWMHJkRmlNUEkza0RZ?=
 =?utf-8?B?d2pNTUVNNXByVUo3QUpRSzc1TEhzVm9Wd1lYd0pnWVNoRmF0MFNTcjNJK0Nr?=
 =?utf-8?B?NS8xc202cHlxNVBHK2VqY3JMQTJmSXZRQm42a2I4dGxzY01CZ0h5Qy85aGsw?=
 =?utf-8?B?bnJtelJmVE1yMzM3N0xXWVZvTFhqeU1jcGJ1OEkva2RLdVRFUjUyWEtLOFdN?=
 =?utf-8?B?bHpVUytNZm1aM20vcE1xNTVwQmw3eVJYZHUzN1I0MWRETzU1elI1NjFrYlRj?=
 =?utf-8?B?cnc5SkhQZXFkajErRDErQU9oK1NobS8vMVU2YjBvWjkvMkJDMnB1SzZuWE40?=
 =?utf-8?B?UTVENW54eUhiK2EyQWthOFRvUzVjZ0ZDeVJrRmU3YzJlMHo0TEZmMlRBRkY1?=
 =?utf-8?B?bjNRdXpubTd5MUI4TWxoU2VxZEtOUk16dEZzVkU5aW4zZDNGdm4zTXlrV0Z6?=
 =?utf-8?B?c0FCWko5aXJ6MHozaWNyQUNxRHBmakNKbkpwYXAzNk01b1doeE5EQWhqNllz?=
 =?utf-8?B?c3hLODBwK3BJM2thMjZ5VU5QREVyVU91bGpNVVpnVXVPc3RvemZESjM1OE5y?=
 =?utf-8?Q?QPc/RLepU0fMW2dSf3Zkotzs8POoj4ql?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 19d887da-c1d5-4567-6267-08df61e2ff8a
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:26:08.9573
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9675

>
>
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
>
> virtnet_config_changed_work() treats VIRTIO_NET_S_ANNOUNCE as a request
> to send gratuitous packets and to acknowledge the request on the
> control virtqueue. The acknowledgment is sent through
> virtnet_ack_link_announce(), which calls virtnet_send_command(). That
> path hits BUG_ON(!VIRTIO_NET_F_CTRL_VQ) when the control virtqueue was
> not negotiated.
>
> The driver already rejects a device that offers
> VIRTIO_NET_F_GUEST_ANNOUNCE without VIRTIO_NET_F_CTRL_VQ. It does not
> check the feature before acting on the status bit. A device that
> offers VIRTIO_NET_F_STATUS, does not offer GUEST_ANNOUNCE or CTRL_VQ,
> and sets VIRTIO_NET_S_ANNOUNCE in config space therefore reaches
> virtnet_send_command() and oopses. The same path is present on
> mainline.
>
> One observed configuration is a device with MAC, MRG_RXBUF, STATUS and
> GUEST_CSUM, and with status set to 0xaa. That value has
> VIRTIO_NET_S_ANNOUNCE set. On mainline the failing path is
> virtnet_config_changed_work() -> virtnet_ack_link_announce() ->
> virtnet_send_command() -> virtnet_send_command_reply(), which hits
> BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
>
> The BUG_ON executes ud2 and oopses in the events workqueue running
> virtnet_config_changed_work(). This happens while the guest is
> bringing the interface up. A malicious device can therefore oops the
> guest, and panic it if panic_on_oops is set. This is a denial of
> service.

dos are outside the threat model.

A hypervisor is inherently capable of stopping a guest. What extra benefits=
 do we get by acceptting this patch?

> The virtio specification allows the device to request an announcement
> only after the driver has negotiated VIRTIO_NET_F_GUEST_ANNOUNCE, and
> that feature depends on VIRTIO_NET_F_CTRL_VQ. Ignore the status bit
> unless GUEST_ANNOUNCE was negotiated. Link status continues to be
> handled as before.
>
> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org

If we were to CC the 'stable', is there an actual device that could trigger=
 this? or is this conclusion based solely on theoretical reasoning?

> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> ---
>  drivers/net/virtio_net.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3..0e4e9f4 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work=
_struct *work)
>  				 struct virtio_net_config, status, &v) < 0)
>  		return;
>=20
> -	if (v & VIRTIO_NET_S_ANNOUNCE) {
> +	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
> +	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
>
Eugenio P=C3=A9rez also change this line, this might be conflict

https://lore.kernel.org/all/20261210162851%2E743693%2D1%2Deperezma%40redhat=
%2Ecom/
>
>  		netdev_notify_peers(vi->dev);
>  		virtnet_ack_link_announce(vi);
>  	}
> --
> 2.34.1
>
>
