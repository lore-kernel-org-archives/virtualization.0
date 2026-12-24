Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798130740;
	b=4hOm+1eZ3KaVJx3dXIKrdThnjq1FlEvOEI2qyAqQ0Wld1Cjpvat8RzHq3hEEiscAxOMq
	 DrXT7FCyQbXOiPiQoNOsm8djJ8KU7M/R8b/gSwxtC4prqO/cD+E1lbnMx8ZV/J21DNOFg
	 HkzU61LFun/bqTYh7v+6c/14EZODHENIRtqnKYqaacg49+aGxzdHuu0DmEimKiEd3Kncr
	 rm+X0tNWuPDrvZmifYn/weBAOG0UuEJAv27aKmaYsi9VBkkRmmdkcFzOTvoVvGxKmSV1A
	 UxM0riAbjZPcLYaQYnhCflSaNyIv9Nv2cQXHMyoxia1W9u2LET86h0FbVTYifbFI3Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130740;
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
	bh=ueMvDexkAw5X3IVej6gWpNzzJlvXizacPdheVZ9lRtY=;
	b=OD8BGFiyMZ/K1zjQjtzd7Iowqp46ZMOkLk48Xzu7dSUsG/U2IH22pVKIqlGSrCWOHw9x
	 RsrEreCJekycxRmgeNlJOq77qF+9y6rIypKCr8xJPo10GoIJ+1O/ld8aHSkCjZHZEYWCE
	 lDf+TqFEwjtObjzpO2Dh5Wk+GNmsh7Rvymro8d4CeGNbvLSAPm+aStg1lBHXSbOFVhtyG
	 dQCtIcGLMW7a3Jz8iAP/+RC5ZDlnhPbpqZww+xa89dv29okcI4jvzbf/mSkkAZ7AAES7t
	 7hjxU8gNk0BVV+w45zdiQtJJrxAVTMEESo/nDaObeAeuau//IRmmK3hSirOWQuI62fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ULai2q58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.27
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011027.outbound.protection.outlook.com [52.103.43.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11828606A327
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 16:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11828606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ULai2q58
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FT1OkmVzy6y9oN8RCqDIOv9hVlWyxEYePnbZ7XzMB0OTPq0N0AmZrpxHVI2Ag7LrPVe+adJQBSVD6wBJM01R1uc9mvraGLNLhcFJaABUdf0iLHyR6eSoskTx+5JsctZrexLcJnV3cYtp76MH6l0LzIJ/sr8pXvEZ4WidbmafmXI6039qf1buV4dZN87AmCmvsFdEg3fF9dD5C/Bd2yGOUlvO+y3a81kehGv2pMS6i4Z8LPNcVuFKw6JDv0sshIM4Y8M5+hieJAaamDsSbWTb6dnbhES68T+6Q907ODf+jDDHNFjqJj1TzeiosK/2+dTpWKU6u4+8BaDp+aIgGcaqkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ueMvDexkAw5X3IVej6gWpNzzJlvXizacPdheVZ9lRtY=;
 b=FVrLYOiGbvLsCy6eUCdDClSFTmNhX/KHQQOKug8V5JG5EXg/oGVqs2CKxjhGUU8iGC+0sH2cOCXcMHWvPBsuUfUuBBEifIcmK3WonlE3bnfd1u38FCB6wkDu9rk36svI1ZTMH3QWfYMiBjkuKUE7E2I0nG5pFv4cuYr0OYGNac0MB0YH9zGjWNFIf4KgJKkXDdA9M7rvVG3s17lwN+fmjN+u1rrZluHLkOAJn66N4TJSuy0pl89A93b2eEJYm3jrS0RYl6mhiEgw0dPzk0TBzsmYfiZPnfpiATDGVPo8cmfqv4bIpwicCs/k6toUJUjbRAf//ZqIyRWM8wqHWxqLlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ueMvDexkAw5X3IVej6gWpNzzJlvXizacPdheVZ9lRtY=;
 b=ULai2q58SVTAm5/taLcXHKZQkHS4lqGoT/DRiIJTxw+FIXXFqkCdh9bJiB6QFT3vsGS5sDiT7Bf62dJELN6wxUtaS+ITM2K2eggE4K9lwqNPfz20/BLEzgXYS9b2104QrwjRBakOwpDrLM162O9V2QzvEeWOCMbLQEZqQ0O2IbZ0v05IQdOmdyK+Psk77nJJ7fteujmX2TrflOgEbd5DffQ0cRk39viI3gyd2rM9bwbnITEJlsplFcKYjlIRu76sMmf3suzBHDJEauXQggHENXKHmZtcUILwHITdinZ7Qr/ljFUd7ZO582ZuILdDbCJshHMqhns9GDVjKhe2VyM4EA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY4PR01MB646497.jpnprd01.prod.outlook.com (2603:1096:403:703::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 24 Dec
 2026 16:45:33 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 16:45:33 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] virtio-net: remove redundant ctx array in virtnet_find_vqs()
Message-ID:
 <OS3PR01MB10251B7384185B2849EBA61DCE726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <wangsinggg@126.com>
Cc: <mst@redhat.com>, <jasowang@redhat.com>, 
	<xuanzhuo@linux.alibaba.com>, <eperezma@redhat.com>, 
	<andrew%2Bnetdev@lunn.ch>, <davem@davemloft.net>, 
	<edumazet@google.com>, <kuba@kernel.org>, 
	<pabeni@redhat.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<wangsong01@kylinos.cn>
In-Reply-To: <20261224123306.848057-1-wangsinggg@126.com>
References: <20261224123306.848057-1-wangsinggg@126.com>
Date: Thu, 24 Dec 2026 16:45:28 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SE2P216CA0063.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::12) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <7713e97f-27e2-4c1a-a259-108523ecff54@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY4PR01MB646497:EE_
X-MS-Office365-Filtering-Correlation-Id: e967732e-14e0-4f19-677b-08df61dd538b
X-MS-Exchange-SLBlob-MailProps:
	Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIpNG7O4zrHxgRJ3ysUTfiNPyAyi9yNtOlH/NnpPxG44JtPVr6SY/dcVOYOaIwPS51JVWTKcyRk2/gmmO578tikbNrzgHVCufq8WcU7Tw7Ehxl4aHqv9L56/MBMwG7e0TtW6d/B1OA9Gexitd3WMozoLbXBY52xAccFp2XWg4UszS2nIBV7lzijhDTYzcp5jBA8/wWp3A1PAIqZlWFiUMZKkVswIeb7lXRax1vsfTYFER/gfY4MGOolprFzAgea78Tt+ylaXFCInI9IgXUvX1Dkgvvcp57jHCdmoSbx8OLeLiTQZK2f6c9WJhgH1/GasTZXxaAkVoLT2OPPunu8lUqYfqq4ynHbCh0Nf/Tu7ch9OpYJG7944kiHLRBW6Rg5krvIDlK5yfEHGPbTu0ABH9NUmHqdiI7CuOHCv7xylOBnibnedXWq5Pzr8VAeJ97uBepqFKKeoN2XKi4K2iI19PiPele2Etut/1/Iv8uDc4FPqxnM2j4ueUILc1r+BdWhNzS2+zNnh012WQqe8DD2ehxS67xKDW7z6NyV8ro8fblYikk7z1M6v6T9JK7dTW5d/SC2Fvd5+IIUSIH244Wyg51pUfW+jytccHsIBA/7ELexRId4Knhr0bO7n77JHh6JZla9WHsHAqXIlsFQv2rC6VBy05nZAKLHbBlj7WI09NLbfmFZAS1boEixcIWmfb8mf7ha7qQJxiPApwhQtqaR2kKzE4PGekmk4WETqpewzjAmT0=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|24121999003|8060799015|19110799012|4140399003|23021999003|5072599009|55001999006|25031999004|6090799003|22091999003|41001999006|15080799012|24021099003|261223233016899003|52005399003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WEpWSWNGdU5IdWF1RUZpU04vcUdOOEt1L3JYVnZoRWVRTTlKMWFlY3N6amFN?=
 =?utf-8?B?UEV6dWRDSWowOG9NWktEOXJVNW1zUFdKdENoOEwyOW5HUitTZnlrNjlUc05Y?=
 =?utf-8?B?ZWZIZitKZGQvNjZVWDFNeGQvZHBiWks4Um4vTEhLTWoyUlc3akZwaGQrazdo?=
 =?utf-8?B?eVNuZi9GcFNPQ1lTVjlFcWlmb011MktEVjJhMVQ2RllEcFVYUjRLditDNUJS?=
 =?utf-8?B?TG5RNXdYT2hiR0VQVUk4ZUdoNWppem1qeENCYnVBZHU0WElHclJkOFIvWHhx?=
 =?utf-8?B?TVJRc21BdGcvdE5TbG5NK29FdExsQTRGbGs2NGlEZVhiSHVYTGRLQ1NCRVJP?=
 =?utf-8?B?dnp1YUZnTHdaN3JRdm1rREJNSGpnLzFiaHZjWGRldzZwVWFabEpNU3huVDFi?=
 =?utf-8?B?akxCK2ZCV0p3blA4T0NWMHJ3bmxxM0lVVG9aeW9PRWh0RDN6cGRmODJCeDh5?=
 =?utf-8?B?TnlGc2YxVWtEdVF4WjZ1RWFiN21IdHYyOTAvRHF5NjEwVVppQnF4WDdaM1FQ?=
 =?utf-8?B?aEtQN05IWmp6bVMzSUxPN08zS21OZU9BYkVUQWdRMGNDZE5BcEZXY2c5cXc4?=
 =?utf-8?B?K2gxdFhlMkh2QkNHMGF0STdNaWUvdXQ2bjhMVmZPVXFCdnRSYVN2Ukh0V2lv?=
 =?utf-8?B?UXZOcElmazM0OFphRFZ4UFB1Q1ZUeVN2WlFSL2pwZGI3VGJtekE2a2ZDS09K?=
 =?utf-8?B?eUFzamdHSTBmMUc0MjJXNFpLbmhtdDZoelBMbjZrY1RHN3ErTlJGMC90VzRI?=
 =?utf-8?B?TitMeW9MSUtyR2VGVEJocTJuR0RQTHpqTzV4VmZkTGdXeTlCWlFXZ1RKNkFP?=
 =?utf-8?B?Z3BSWmtCa2ZtaHZvWW1scTRJcEhIL2ZmYXZSOSs4dnNPZUFzMUFsNWRrVTZJ?=
 =?utf-8?B?aEtSeXU0bkE1TitKRko1TjdoZTNhTnVIM3Z5K2RyVC9tYUlMVE8yTGhlcGZ2?=
 =?utf-8?B?ODhic0dKcEdMOENTNHFNcDh5TFZTeGhVRVNnYXdlZmcvdlBlLzdDS2tzbS9R?=
 =?utf-8?B?Qk82a0ZkeDJBS084T0xFUFcrR3NqUU1US1RaRVFpSFpoOGdJNUs1WGd2MG1j?=
 =?utf-8?B?YU4xUnpzSUYzTEFwVE8wdHoySU5wSDF0YWlNZjRDR1pGZjdWMUw3cElkTHZG?=
 =?utf-8?B?Rm5pRlJycVlmaXZCWXZFUlc3SU9kUHI3OVBOQmRNMmFtbjhreGwrdCttczgr?=
 =?utf-8?B?RzM4U0R3NWFmS2R0ZWpYeEhnYWRRYitkN2liYlphMUVXYURXclMxY3FMSE9J?=
 =?utf-8?B?M054d1l2Q0d2eGUzMnpXcXFraTAxZEs4OE80clgyVy8wZGE5MnNMNW9lWUYw?=
 =?utf-8?B?UnRqMEV1Tng0M3FsSWJPUUdCTlpOOWpGcUl0RFkxT0RxVFg3RlNyckZGWUp4?=
 =?utf-8?B?ZC9VNjNCMDluNzI2U2FZODg2ZEYvMDBLNzJ4WjgwQTZDQ2hEc2xrZzRDVW1J?=
 =?utf-8?B?MENxU1krTzVLYUNGdW1Hd0wrQ0ZzN2ZGL3Z4SDZoaGNhMjV2N3RORktCdkhS?=
 =?utf-8?Q?Be5vd4uFuESohlUSbKAY3iy14pG?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0ZYRHU3L0I3TUhaeGNROGtxaXpiTjVsZmUzUi9iT2FSNStnRVpHQVJIakUv?=
 =?utf-8?B?K3c3azNxZUZpNUtuRk1wR0RHUE56bE9NSzdGM3RFdVIvb0R0djdxclU5dG4w?=
 =?utf-8?B?Vm41K05MMjZwdHVPMlAvN3A3aW01cFB6TTVXeXlFQmd4UFpieCtUZ2FHNjBH?=
 =?utf-8?B?b0hkeTZFdExZcnRadG14SnBtUTZwcnhoVGQ5TmU4Zm8wSjJIUjZxd0JOb2tC?=
 =?utf-8?B?QU9xdGUwbkxNNnhiczRWVE0wZElxbDJSY29DRE11d2YrT09xUDI1cWhNcTlB?=
 =?utf-8?B?NjJtaGFhOGlTa01xNHl2YnFZSktzbUtQMDQ3WUFVMkRMTkQ0WWxWOEhjZUdF?=
 =?utf-8?B?cDlUbkovenE3bU41bUdXTUNWeUFockMzNXhGSUsxRWVpaWUwYWo3MklxNXVu?=
 =?utf-8?B?RFJhMHA3RlY0ZkZuTHBQblgrbEJJYkRkMTRGVmx0clhMUUExMTFpdWpJbUYz?=
 =?utf-8?B?NEpPRE1IOGh5SUdMUnp6dUk1Nkt0UXBYcVI5Qk9wQ1VLeHBrejlNSU5rUjMz?=
 =?utf-8?B?ZEZXMW9IKzFhMlA2OU5acjR0OXNUd3YxTTBJTG8xaGRvdXUzV082OCttTVkx?=
 =?utf-8?B?VS9lYldleWVkQ21TOS9LbU4wNE0vdFpLc2RLUTB6VnUra2x5Z3N1L0hKTHhi?=
 =?utf-8?B?aUlTdi94eWdjaEtBUVFtbzE2dVdGZUdnOWRPNmpRUFJURG4rOS9VU0RxdXJT?=
 =?utf-8?B?Q29BWVAxZk93Tm1ZbXlHL2poT21pYTFhOTE4VjN6eTVZY1JZeGdEeWp6WmJR?=
 =?utf-8?B?dWxiV0FlYXorNGpCeDBaYmVrWWlOdmZnbm5mTVZHb0pvZXJIVXFVQy9zcXIr?=
 =?utf-8?B?czBtUHgySjREd3ZyTmQ3U29LMnAxT1hGRkkrUm9IZlJlNGg3T2E0MDR3U2lr?=
 =?utf-8?B?RmxDZDF3S1RQTGJKaU9oenh3M2pTby82Tko3OUJqbjVHbGx2dW9Jb2Uwbk5j?=
 =?utf-8?B?ckt2MnZsUHQ2d2dKQlVLM0w4QXMwOGxtVGs2SUl5N3cyMmEza3IzQUNNNnFR?=
 =?utf-8?B?ZVc1VC9hVXF4MEVXdGZjUExXNFF4MWE2NHpHTG40dXdXNVloTUpMeWIzNExr?=
 =?utf-8?B?eWZWdW9ZQzIwY24vY0dzNmVaN1NBT0JzZXhpK2x2aS9vZzZpb2NMNXppa2Fv?=
 =?utf-8?B?ZC9zWE1ySFZWcUhwY2dnSVJSK0EraXdURXN5VVdqVjAvZHRhNExjaHRyc1l4?=
 =?utf-8?B?U2dRQ25paWJsWEZsdDJtUlRqSnVHT2FEYlltYThmVGZoQm5kZ1hGLzEyRm83?=
 =?utf-8?B?eFdueXl1ekQwNzFRaUduUVo5SWc5aC8wSitKWHVTZ0VEMkJ5V3EvTnRKalRn?=
 =?utf-8?B?c1o2cEQ1OHErVzVPN1l3dWQvTkphak9Jb3BabmJKTm5jNHZNVXdjMHhxSjBT?=
 =?utf-8?B?M1RadUtKUGtPRHJKd0dnalNnV205V3VBUjhjZWlDVGlYMDdHL1pFalZINkdI?=
 =?utf-8?B?NFUrQW1jVFBuTzhQc2duRHFRMUhLdlJCMHY1ZnU3MEpSbUxmUXM3TW4vRUQz?=
 =?utf-8?B?VE5ZNnEwZ0lQRWwwMmFxQlVBdEtqeFlPblo4YkIzSjAxZHVQbDVJZlRzTlNn?=
 =?utf-8?B?c0trejJtSGxFTExwd0JvUTBua3JURStsd01xNjczSm5lWVFnTE9mYi9JcWZj?=
 =?utf-8?B?UWZ2MWZWSGNMdFBadjdycUJSRU1GU2VPQzJOMndoNjgzbTN5MEVzREFxajlY?=
 =?utf-8?B?OUllQ1J4SlkzRUk2OWxLTmZIYzZIUXZma3Nnb1UvWFdRVUN3dWxkOTFDMXM1?=
 =?utf-8?B?RkJEYXliQkQ4bDhFb0hVSXcxRFVrTWlGQVVUVzVhWCs3a0c3VmJwMFdmOWM3?=
 =?utf-8?B?MkR5MGxlSVN5Y2huZWFjbE9UOGZwVkF6WDBxQWhZSmxEK3g1MVg5SXhnSDh5?=
 =?utf-8?B?dVo4N3ZzN1ZIaEl0TW5tSG1XUGZuek9iMTlFbFhpV09KNitHSTRSWlVtT1l3?=
 =?utf-8?Q?eMD0yqhOjUcjvAcp6zsBf6IH3vFS9Fj+?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: e967732e-14e0-4f19-677b-08df61dd538b
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 16:45:33.0398
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB646497

> From: wangsong <wangsong01@kylinos.cn>
>
> The ctx array is never populated or read element-wise; it is only
> used as a non-NULL flag to decide whether to set vqs_info[].ctx for
> the RX queues. This is a leftover from the old find_vqs API which
> took a per-queue ctx array.
>
> Replace it with a stack bool to remove the pointless allocation, its
> -ENOMEM failure path and the err_ctx label.
>
> No functional change intended.
>
> Signed-off-by: wangsong <wangsong01@kylinos.cn>
> ---
>  drivers/net/virtio_net.c | 13 ++-----------
>  1 file changed, 2 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index f4adcfee7..2b79dc06b 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6409,7 +6409,7 @@ static int virtnet_find_vqs(struct virtnet_info *vi=
)
>  	struct virtqueue **vqs;
>  	int ret =3D -ENOMEM;
>  	int total_vqs;
> -	bool *ctx;
> +	bool use_ctx =3D vi->mergeable_rx_bufs || !vi->big_packets;

The code looks a bit odd;

local variables are ordered from longest to shortest, right?

>  	u16 i;
>=20
>  	/* We expect 1 RX virtqueue followed by 1 TX virtqueue, followed by
> @@ -6426,13 +6426,6 @@ static int virtnet_find_vqs(struct virtnet_info *v=
i)
>  	vqs_info =3D kzalloc_objs(*vqs_info, total_vqs);
>  	if (!vqs_info)
>  		goto err_vqs_info;
> -	if (vi->mergeable_rx_bufs || !vi->big_packets) {
> -		ctx =3D kzalloc_objs(*ctx, total_vqs);
> -		if (!ctx)
> -			goto err_ctx;
> -	} else {
> -		ctx =3D NULL;
> -	}
>=20
>  	/* Parameters for control virtqueue, if any */
>  	if (vi->has_cvq) {
> @@ -6447,7 +6440,7 @@ static int virtnet_find_vqs(struct virtnet_info *vi=
)
>  		sprintf(vi->sq[i].name, "output.%u", i);
>  		vqs_info[rxq2vq(i)].name =3D vi->rq[i].name;
>  		vqs_info[txq2vq(i)].name =3D vi->sq[i].name;
> -		if (ctx)
> +		if (use_ctx)
>  			vqs_info[rxq2vq(i)].ctx =3D true;
can we modify it like this ?

vqs_info[rxq2vq(i)].ctx =3D vi->mergeable_rx_bufs || !vi->big_packets;

This doesn't even require local var :)

Reviewed-by: Jiaming <fan.jiaming@hotmail.com>
>  	}
>=20
> @@ -6469,8 +6462,6 @@ static int virtnet_find_vqs(struct virtnet_info *vi=
)
>  	/* run here: ret =3D=3D 0. */
>=20
>  err_find:
> -	kfree(ctx);
> -err_ctx:
>  	kfree(vqs_info);
>  err_vqs_info:
>  	kfree(vqs);
> --
> 2.25.1
>
>
