Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798797129;
	b=ircGMAkezwCXYsiOkN6IDP6BtRjKXX4qEWLWgyGz0X3RF+gWtXd0wwrdPZX4q+r0QyxG
	 3amlILxCXQpP8gfMK9+xgcxXZMwvlmY27V5Fvna/qWt3Z0HYmrezeulk18Bhd1OOzMa9z
	 x0Pe5j3Gp+ORH+gd345X+efmpMFDkmn473EGF60V2gV7XJAVVJNHjqHysfyiRr2kfyeCe
	 JZeyzlHn4sH+r6mYW1lktsWVQs/2sTYSSTMkE5rxonM0iz0Ex+FeKCEo8jyJv4QSX0Tdg
	 H3qqGG6IahJAoNFeUgBGoF2GGUwKzrJMxFvBY4G1SGDNlELk4dP5NdwPRY0WHtw/8bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797129;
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
	bh=RIfVs1STFUBOMUvdkgiBFd8Sk/mKCnmhP5Fn53CW+pc=;
	b=ZVnXmbnL6cjpvdCE88NVoXGmXCFcHAB5eyqeA+DwmLPSBaOvvLp34M2jop63GoKzjo4o
	 qMvsqOzY1swxTwEh1QpU92iUkoOzlh8yv4ghXYZ+DI08MZ1ZVDK6kHEOcBqpAHCKIT1ha
	 0LbIbKP/hYTmvcq+s0OLo9jXUDQ+cVJhTUVuzgbYOX5RWuukrc6RelDMNP+jsOTYI6NsL
	 fqIkpUlH4C4mmkNOJmLxwkLVA+2MtlP1QCUBWT9GOstVYLdp0Cy5NH30gRALZohGePejs
	 vEXz1jy1T/j33gAHxfBUN7pyCLlgtywDH0cepKPZs4gUGGxAjQN4ZftVE/+mjxRPEnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=I+utl98Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.38
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011038.outbound.protection.outlook.com [52.103.43.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE019606A686
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 09:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE019606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=I+utl98Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W0kA3fjZ/mkHfIaVTGRZWU2Qb+tbXeKZiAuJ5h0OhcNVANPE7OpezLociJdq4ttNZIYrFyCaDBsKEvuX+83rGDkP8V7e+/BFr94bPBfiLCACJCdwX+MhzVXiWLYfb9PciJZd+i3JNjAmyQwHILLBb4Mmu6zuC0pVFlup2FjrCFpEgr/+Ziy0wy3GLMTfYD1wY0GTvyQjMgX2F+CT7YiJMcsEVgaT63FDoGQu2/CP3a8kyeklaAVpKqWGmqdSLHBGyxdfCalsc72z/j2v+PtMZGstl2gaKDt0aZ1wCrlLbFOa6zA1iDXzSXHbQaPIMNMWCZ30/I/AHB61623ta5cJ4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RIfVs1STFUBOMUvdkgiBFd8Sk/mKCnmhP5Fn53CW+pc=;
 b=P8G8XzeIxXAyJW21Ry216LcoNdVjX/8xM4vA6+sHR+o/j5i34+qotthscva5qr6SQsWP6GflavFVpq4Yl1ZUC7hrg6iWg9fKem/CEPyhtS0GdaO3eNFbyHEjxGNvKhk7fOVWTnzE0KaKzKdE3XBEI06L8MzCf9hLpzNfHA5/PiFLl57RtlIynL1HoHWEFpBRRt8chZgKoCLkOfufKbtLiPOdaSxZUKcLryfAmaXIJch3jAnGlWeTT5TrXUA4Him6jcGMc1TZEMipTkc1VmTXSgUNEVUKR1TJD731y0DV+0AcjIvHuSfFdcVC4vC1FvFtMGNVpWEU7Tawol3SUHzwMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RIfVs1STFUBOMUvdkgiBFd8Sk/mKCnmhP5Fn53CW+pc=;
 b=I+utl98Zir6hqJujULNMjlU0k0UYMaXM3W6TfpX2gmeB9pssnwKQ9fkEiwjYjK0ObouUqlQxW25Gx4GBRPPzM1nCLPc9DmR/SsXwroNSaOHFMdET/IUSXi5C5jfgXHt9DnbD04ViZl6+KW/K2xFO11yq7S1TUeNaZmb+7MC2YaP2YFuV5hIQlt8WdoVb61T8a6bt5wi6tBnNXhaAp7z5J+wiM+Iu3JEi4xMCmTi86nV3JeUTpEQdFWnywBgscGmnRHtvFl72me3OC0nnRyAJCtG2w+GpMXAu/gipD9n2Te7N3eZOTr9cQz8le0nxaJoMJCalIutVECVpncZwpFhjOw==
Received: from TYWPR01MB10258.jpnprd01.prod.outlook.com (2603:1096:400:1d5::9)
 by OSBPR01MB156808.jpnprd01.prod.outlook.com (2603:1096:604:42::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 09:52:02 +0000
Received: from TYWPR01MB10258.jpnprd01.prod.outlook.com
 ([fe80::c9dd:461:aed9:cdc7]) by TYWPR01MB10258.jpnprd01.prod.outlook.com
 ([fe80::c9dd:461:aed9:cdc7%5]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 09:52:02 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH net] virtio_net: reject unsupported adaptive RX coalescing
Message-ID:
 <TYWPR01MB10258D9C2FD7C9AC14F515409E72EA@TYWPR01MB10258.jpnprd01.prod.outlook.com>
To: "Xiong Weimin" <xiongweimin@kylinos.cn>
Cc: "Jiaming Fan" <fan.jiaming@hotmail.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, "Jason Wang" <jasowangio@gmail.com>, 
	"Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>
In-Reply-To: <20270101062919.1583744-1-xiongweimin@kylinos.cn>
References: <20261231022335.1439685-1-xiongweimin@kylinos.cn>
	<OS3PR01MB10251895CADEF83FE7B4BD9F5E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<20270101062919.1583744-1-xiongweimin@kylinos.cn>
Date: Fri, 1 Jan 2027 09:51:57 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0059.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::12) To TYWPR01MB10258.jpnprd01.prod.outlook.com
 (2603:1096:400:1d5::9)
X-Microsoft-Original-Message-ID:
 <1284360b-af28-497d-a5db-05aae2bbee42@milk.local>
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
X-MS-TrafficTypeDiagnostic: TYWPR01MB10258:EE_|OSBPR01MB156808:EE_
X-MS-Office365-Filtering-Correlation-Id: 28b19e53-0a80-4b25-f01b-08df67ece280
X-MS-Exchange-SLBlob-MailProps:
	WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRlynG4eD/9S974zDSDZORcLXegT7YtiVyPtcSMWBNUxR7Pwm46bTkKZcneCQ3cue9FCEGxCUAbWp/nZdEK1AGJrM2DO4Z8ZTqY+pWBpgVMxb4RoqNT49l6du3/usoTFcUQVHAF7XvN/hXKWFxxmO1H+jHpNtN9HwWV0ij8hAAAyJFnrYiTUQSAaETMbsCTns3JSeeuDA+b0jIMbrbyphVBYv1CazFSkSdKRJ4lklF+jeAMmmlTuih86skCWcERNUhDV9Q36oME5d8OkEvYsialA7iURDQ1t7T2siepZ4KL+zLWnWE8nYtA5ZtGlLErKRUYtlEZSp/fJfqBh32gLesCJiwQ80IGg78XtqjtchO+cp9Kw/UdGeU4vQjErolO5CffJPgiPNA31VjAZu3kY/GM9YiU9qOx+PUPzfOh48/qBYmdFX7QCbVzJmIMhwjo3lw4hqQsipWCiSmFdzvKY3GcdxQSLta/hFAsAYH6orVUadpcgD1NndIs5geO1FOX0UQ6WjJ5t5diyLb5rHgO76yyouMuRr2N1eKTU4hVUyqM+sdLr1npC37HG72wXkDV2o+AhqX8y1HPxVyjG/yM+Vy+NN9QcDWrx1zHdfWbIJFZt8t5UvLGh5JaYL+VavZ+G2hwaPJbLxgZaakZH9agEAK9WU6mOiDyDhhgg2+ZL5P9zWxz3a6H+D+Fy2nmGHp8qM+gaObhlQfmBssbTbHQLAjVyGyiGIEwd6e+zUqf88f1mY=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|12121999013|25031999004|24121999003|15080799012|23021999003|22091999003|55001999006|24021099003|25010399006|5072599009|8060799015|19110799012|6090799003|51005399006|261223233016899003|40105399003|56899033|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?aDkxMEZjVEpsb0FHZkFaRm5FdWYrbkNYdVpxdkoxVDUyK3VNL21iWU0yR1FB?=
 =?utf-8?B?SFI5bjBMZkhXMEM0RkM1SFBEdC8xRzg1dHJiMUFKTkRKQlpIQzg2SjBYdk8z?=
 =?utf-8?B?NWdtaVo5MG94UVdpa0FkNVAvaHlOUEp2eVJmZWZJMEsyTTh3RmZTUUdnNmdI?=
 =?utf-8?B?OUR1VWtEMzh3WDNVS0hoa0RVTHV0QUpVTlRRRkdRNEN6dS9mSGN3RTBNUDdT?=
 =?utf-8?B?WFF6OWQ4Q0JXb3p6dGdKZnp3QjRGZkNQeW1uY1F6YUZKSXVJZG1OcThhTTYw?=
 =?utf-8?B?ZEc1QlJhNUU4dXdiN3ZVQzU2cEljd3B0MUZCRzZIOE5CUzlzUVFNd3ZtNWlm?=
 =?utf-8?B?UGsxVG9iaXUyR0FCSllld0ZZbElkYVBjcUhmU29IUncreVJ2bTRMM2lqeUFu?=
 =?utf-8?B?M1FGRHAvMitISGp0RWtsTzRGVGRMd05PWUpjY09oVStuVXJ0cXVGMittNjhL?=
 =?utf-8?B?aVJCUFUwbTFVekVVbFBBRldwSmkwdkFGaG14V3Y3TTE5cVJnd1RFZUVWd1VU?=
 =?utf-8?B?L0p3TldRckg3Mm4zUEI0QWlmRzRRRWNFdlBuZm1LWlRvKzhTc1FDV3dadkp3?=
 =?utf-8?B?c2gzWjliRWJrc2Y2R0hBeFN0Y0R5RUN0SGRDRUc0U2RVNWpVQTl1aVZUbVNt?=
 =?utf-8?B?dm02SDJ0WWc1c1A0R1E4V2N1ZmZKUTc1RXNiOWZPcEowQmtPTGF4MTBJMVJK?=
 =?utf-8?B?UHNYTExucEpaenhsdVZNZllBOEJlRzFsQjMxa3A3cEpBclhzN3Y0K0p5aE5r?=
 =?utf-8?B?U3N6REZ5TnFJUzR5RTYzWDNoK3lpaW5yZnUrbFlseFJ6c244VWV6VjZjUmJu?=
 =?utf-8?B?T1dQNUNaTEprUWdWU0k2U2hlSWk5a3BoVC9wQ25aQ1VEY2RucWI0YVUwSENZ?=
 =?utf-8?B?bUN0TlR4a1gxdTB3OWtHdjlneDNhQ2tkamFSZjVIMUZNY2tJUlhGeWVtY1V1?=
 =?utf-8?B?MkNtQUNkaFZJdUdNa3JHR3dDekVLWE96WkhEaXc1NGM3MHlDSG81dnJhR2VN?=
 =?utf-8?B?YUR5N0dpQncrZTJTaWJJVzRwbUx3KzNTWm9oYWowSUhQZ0k5SVVCVkJCL0Nx?=
 =?utf-8?B?WTNuM2trRU5UbmxsU0g3Y3BaTmFhVG1rUHd5bU1HTXBQd25sWVRpT1FFTjJs?=
 =?utf-8?B?QnVhemFjd3ROZHdLdVFBeGpxc3VhY21DZVpDemR5VWZ3VDZKSDdjWTgzS1V2?=
 =?utf-8?B?cDdWSXhGWFN3dWdzZmhvcktlZ3l5MHpXSk9GU0UvaXY5MGE2a0pLby9QbmI4?=
 =?utf-8?B?eWMvOVIrUStCQlQvbjZ0endpY0RSTks0MWEvWU1jejJIQWtIZXZabjEycUdM?=
 =?utf-8?B?UVpTUkw2eHBNOGxsYTRtM0w5eml1SGdhYzBiSTM4L1pTVlJ3MUl2MWxhdlJi?=
 =?utf-8?B?WnY2RGNPMzJ0Qmlsei9VTjlNdmRkZ3NqVHJmWjR5WEFZcEgvOW5jTEYxOTdD?=
 =?utf-8?B?RTlxMEVIN3RnbHZxVEtHMVlPSmUwQXlNYk5qY0FsYUtLdlBzRndHaElncTM5?=
 =?utf-8?B?d0ZpcFZnL0ZRWWJ2NUVBK25WV2JPRHhXTHQ5YzhiVFpRYlVPWnhFTjlWWlhZ?=
 =?utf-8?B?bkkrUT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWtPNHltbnVmb1luUWQ0YWFEa1VhTlRUd1lJWnh0eTk0RjFpbGs0SjBLdTQ1?=
 =?utf-8?B?MVl6UDhkTzZXSDBqcEtsUitMRThCN3VKYkZaZ2UwR2J1QzV5T0d0UXdJZDhY?=
 =?utf-8?B?TVYvMnVDQjJNN2prK3pzMGNYTHJaTStLOCtQd05JbFFMWGs5UVEwZGZiekVC?=
 =?utf-8?B?MDBTRkZSNUUxNWlTWkFYUFFHQUZqSVNvRWNuSDJhQ05rV1BYWWNMU2pPbTda?=
 =?utf-8?B?aksza092OE0xZFQrWHZSeEY5YWRYL3U2MzROUjF6cmFvQVltMC9EOVArMEw1?=
 =?utf-8?B?U0VURk9nYW83bER0OHJRM1I1YmM0MElnWnVFRHlTWWtjSzZ2TFdxUXdneU5w?=
 =?utf-8?B?MStnR25xd1hLKzd1QUUyeFlVTVlPSEIwZ3VVQ0tYZCtuVHhjSG1KUktBcFpX?=
 =?utf-8?B?UDV6SkNiRnV1SHptWExvNll2a1FERE5maW9FNGR6ZHB4QTV2TGxKa3V2SjdN?=
 =?utf-8?B?cWpGL3BYelYxeUYvRDhDazZvV3VuY015cnFvbWdQUi9POWhsZS9Fa0ZkVmEr?=
 =?utf-8?B?a0ZpU05KSGxwc2swSElMQisvRGthOWR6eTRBVUJxemtnN3BUWUUrd2NlNTNX?=
 =?utf-8?B?NFQ4aDJSZ3VjVjVrUS9qOHh5eWxhVU8xbFdWVGxlK0JIekxVMzVZbWcwUFFN?=
 =?utf-8?B?VHo1UGhWVXJieUxHVC91a09VK2xjQ2Y2dHRlMHpuaHRzTzBLc3djMzE1MzMv?=
 =?utf-8?B?NU9OQzZlQkJrZVRlVFUvRU8yZFgyVEc5Myt6c3l4bTNyTnkyMFFVSS9sUG9J?=
 =?utf-8?B?dFFacGVRZVVYak5UOTgzOHBNUXBZWUhFSFNYMWJwRUZGVE1IcldXUmd6L0pJ?=
 =?utf-8?B?K0tRNXh3ZmQ3TkhuOFYyM3FjOHJXNVgwYUU0K1YvcEFRUkZHQ0JZSWpmYk9r?=
 =?utf-8?B?Qk9ZZElJa1VhVUk2TmFqUkN6ME1zT1V6TzRFczZRMkN3a2pVUVF0KzBoKzZy?=
 =?utf-8?B?ZExCR1d0QitwZXMxeStvK2hyK1JMQ1FOeitIL3IvUGlINjFUN2ZFREVEL0Fq?=
 =?utf-8?B?cWJudkFNS1dNZXd6K09naGJSQm43S0crKzNFWjVheCtyanNncVBCSFpia21O?=
 =?utf-8?B?VGRLd1EveDhYNmI3bXROWWV1aDlvUUdsN0RGZVJFRDNLK0s1OHI4RnBVdTJB?=
 =?utf-8?B?YnI1SHdzWVJSMlNaMnBudHVhVmorYjNadStCdWtCSjVvcFNJdjViTFlFMEV5?=
 =?utf-8?B?MzVSU29oWlVPU0U0cGpheDdtd1cyTG1DRWJTOEllbjhvcG5MbXExM3Z3TjZC?=
 =?utf-8?B?UmNuNVE3ZVhqYWVrRWxOU0tjb1R6ODFCLzFBUGpDS011d2J6WGNIUTQweVJB?=
 =?utf-8?B?dnJBaWZXVXpPY1pnY0dubmVWRlp0VStneFdJRjJLTGRQRXhaR25GSy9ITWVj?=
 =?utf-8?B?aTRoY2xJVGZNRS8wakVJVTFNcFQ3QnVROHNUb1dCMHdMemEvWjBUenowYUl3?=
 =?utf-8?B?d3ZxdFZQUmZYOVhHWndEQW1YVUxWVTNwMVg0UkdVdW5XOWdmcEZzN2hRbnpD?=
 =?utf-8?B?eXlwVnNnNlpRelA4Nk1aMHhQTmMxbVZ6aEZOd1dJd1E0NDBaTzFjV2p6Z1VC?=
 =?utf-8?B?bXhYbUN5SlFnM0ZYK0NMMzBmVkNwS0o0MDk1QU1SRDVacG5BYW0wcWpEY3c4?=
 =?utf-8?B?UEJ6OTFrM0ZzbE5BNXRIL2hONkV0RnRyb3Jtd0duMjlyQ3ErR3dOeHRsME1S?=
 =?utf-8?B?S0R3QSsxanhFdEI0eXFiRTgvNjFqS284V0NuSlJ5czJ6alB3WWhMbzdpVThm?=
 =?utf-8?B?YTU2NlRkcWFrUmlSd28rS3BOMDV5Sm9uV2NNcHFHbnhXMHY2cTBMT00xV0VT?=
 =?utf-8?B?cHEwcFhxWXFZMnpQOXhTVEJnL014SWRRcWRnQTV2bVY5Wm9BRUdNaHZUZHBw?=
 =?utf-8?B?Nm55YVR1d3M4RDdrMnlZUEJBUlJBSERtWG1QOGFRc0JjUkp5MTMwR21OVnRB?=
 =?utf-8?Q?LZDdsAm1FDAvr8BZbut+yFpbUKKgLS+P?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 28b19e53-0a80-4b25-f01b-08df67ece280
X-MS-Exchange-CrossTenant-AuthSource: TYWPR01MB10258.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 09:52:02.4602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSBPR01MB156808

> Hi Jiaming,
>
> Thanks for the pointers. I'll include the netdev maintainers on v2.
>
> I spotted the missing adaptive RX check while reviewing the fallback
> path and reproduced it in a QEMU guest using vdpasim_net.
> Running ethtool -C eth0 adaptive-rx on returned success, but
> ethtool -c eth0 still showed adaptive RX as off. I'll add that
> context and the reproduction steps to the commit message.
>
> Thanks,
> Weimin
You're welcome!

BTW, it's better not to send "naked" replies.=20

Quoting the relevant parts of the previous email helps others follow the di=
scussion. Just a tip from my own experience :)
