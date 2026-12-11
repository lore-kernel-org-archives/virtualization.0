Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009549;
	b=4QlSii9QXfA4pArda6CtKlxmWq4ndC6xPdidmjZ3keOzLmTawjG3TN+Y5KmPF0csnEBC
	 OcG8Gtz3it/pY8hKwgG8qotiDcKy7NiLn7ZX8g+5zjP48rtu10YiQ+nbNuuvChxhgl0jg
	 bF/RHnLtVg1h2wDAei+9wFM1NhqWyxqpBV2ACX74Z9UMHC4uJLZAod2CgRsNDeMCs7l0W
	 ghOJrrmFbBSTm+DlN0dTvlL2sgMQqcjuhOodIbdhHOurvQBV1fvm+2Ue2r+w/PTbTjWZC
	 iB90JEfDJmkIA+UFIceSNs5XPkRyaNDGBVxxhfRvFks1h/aZagJSOC/PLTzEvM6MUWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009549;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:Date:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=v45T8safBydKD1aKsPGS9Bwe0+OWcsurlIEl6pdouFQ=;
	b=tfim8VvQYUto6BvO2dM8/MnUkYzBAs10poUB1Eo+QU0ellCHiL8KU+ySbV6YbIRUdW9g
	 K6heIrJcDZHgf+OtjVeYTbz/7hzsqjY4NLCQuQayZlFtR8MuEy5MMJeL947QxFez/tGJZ
	 sKBx3g7kmOruJhx5umVi85inxtp3JjvJw32PVyCLh3YcSpjDsJeZ9Lz6hR/D0YuTYs0g8
	 dzhdEGP6qi2wRdE0601NkPv9ShDmApkcEaT4MBhffgXmstXr/bCHdiKglg1OHgy4fySpc
	 jlWTlG2+x6SbNRfii+lMZABvmFt1EHpwnX+9itx7mx77GTJFnqVAFiUq8xkoC7/9rMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=SfPMBgdR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.15
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011015.outbound.protection.outlook.com [52.103.66.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD10606A325
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 17:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD10606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=SfPMBgdR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hhVcsbtzXU1PtMZvb0QHeO0unQOOW8mZwS3GflC0/0CDRcNP604PUigBwBgwWEUoRSbHsbqOOzYFgS2JU8RPPRmMFh4eJT31bM+3rtNcI0JbyxcpOODVfhxst7Sj0xxumo0IhkRv1M8sWUs8UwmHlPwSfi3twQYa7Gw4p+7WTJiz5nKqneRSBN9ln7ZI3yUJCkEq95PhXRFvwraaXqBKxNu2yMYLBIhw3R15Xh/GsmpoPQE9EjRYvCh3spmx9vJMBvkB624jLw1Y8DseYRDrhCRVXnse5fO5yGK46OueTOp4lc0gnKl6eVDxrofCq4z/B72HXO3wq5U6fP6+aLlfkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v45T8safBydKD1aKsPGS9Bwe0+OWcsurlIEl6pdouFQ=;
 b=GNTVIwdULLwFRze9s0UipYiPK8dfh8Iykb4K099kvbhuJMVll/AGQIG0yZlfZbHotOT2dSTnykRkQWd6gqbTr8NOhnKE3FWgwmBGzlp15cQVS2dPdcDqsEsmjzpbBUYlzL9PjpcSq77wObjoXZq93HbAf8vEGmG/aY9xd8ojs/BQtyqGcbRHn0xnPmA2ciX4x3JqdwSotzHlk6sCuUFYNFcjkHGHcBXy+AuLtvUN9igng5LQ5XzqH3f3KBTykDvMEPmYlIcS0PYFDWoc98OOe9tuHzWWnOZqrNX8/YDj53oRu4VEAOMKrEomhmsLmm3XzTIoBDz6EQ5mjZ8//VUGjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v45T8safBydKD1aKsPGS9Bwe0+OWcsurlIEl6pdouFQ=;
 b=SfPMBgdRcWezMTxSqoGhtvZaYxitWR+SCG5PeCBae685gesCJ73HFdDz1V7wqd+x4ldF7Q7SBuEwyHuH5O7DxH+JaArItjp1OkbVGtKND6XEI/57mRdJPJqY7KcJWDLr7Bgrl3suSMIFExLpFtZyWrhWQez/DnaNjhoW6o/ebYx92kiMcvs0d+FesbzcGzhkvMSE8FdbS9mS7qDr9Zwi1jDSrgpNkSEWdLk13U5nGaBuscaw9mOXyT2kOLjCbUALiwqzgHoPtNzqMr002iny9XqVKC1j/9VwX3+jzVrtdo8nmg1twMM5H51BonTaksQT0Kaw6ORDoydD2l+e5icc9A==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYRPR01MB14093.jpnprd01.prod.outlook.com (2603:1096:405:223::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 17:19:03 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:19:03 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: [PATCH net] virtio_net: fix teardown and queue access after a failed
	 restore
Message-ID:
 <OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>
Cc: "Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>
Date: Fri, 11 Dec 2026 17:18:35 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0043.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::18) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <908b0f58-4711-4dcb-832f-501beb1cac58@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYRPR01MB14093:EE_
X-MS-Office365-Filtering-Correlation-Id: 9084bc13-0d91-416d-abf8-08df57aada9c
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|5072599009|22091999003|24121999003|55001999006|24021099003|25031999004|15080799012|12121999013|5062599005|41001999006|6090799003|25010399006|51005399006|8060799015|19110799012|3412199025|4302099013|440099028|1602099012|40105399003|12091999003|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?MjNFb0FhdXlaNWZmNy9yb0tNQ1dtOUpZR05uTUdMUnlncW54SEtFdUVGVG80?=
 =?utf-8?B?VjZkeDZRa0JnK1dnd1ZxY0xEblVVZlFMSjMvVVZmR1ROY3ljR3hsc1ljR04v?=
 =?utf-8?B?d0xFS0Rnd3gwNk4xdU4vbVFEZUNjbXVva1FVYlZ3bENNaTRLZnBsVHpzTXZX?=
 =?utf-8?B?QW5SSkNsd1RZUWxmZGpBWWVXbE9EbUlEcjhTT3h6cCtRSWpSNzJhVHJrOWMw?=
 =?utf-8?B?QkJNcVY1czZSNFhtL05QbVRrQnROTXo1M0IybmFaMkEvZE5UTEM5N0dneXlM?=
 =?utf-8?B?d2RWYlJMK0F6eXp1K0hSRkd0emZtVlM1RlJLQTJ6aFdFNVJuK1JRUFdZUDd5?=
 =?utf-8?B?Vk11SDE2SGxyWU9UYjBjeXFIV3ArRnVyb0pOOWIwcVZmdWk3RVFGakxmL3B6?=
 =?utf-8?B?dDFZZjNtM2w3K1hIYzRXVHk2V0l5dkJhQmwxMkEzWjY3ZnBiL1dRQTlSdDBi?=
 =?utf-8?B?S2gwdmdGUkN4cEtKd1BiNjBWNUpBWTNXZ0Nia0tlR1JZalVVU0FBT3h4ZlU0?=
 =?utf-8?B?ODVFL29rRVdHa29nczBKaDJHd0wwZkhPbUJZL1o1cFBJL1BPMTY0c1Y5UmdB?=
 =?utf-8?B?cS9EQUFDRHl6U3gxVzZNY1F1cTI0TVNSNXNTTmZBMnNDaE1uNmVYSlNOZjJ1?=
 =?utf-8?B?YmpLSnBxNVo3cGR6U1BuOENOV0wzWDhSOW1VdGRVZ1dTa0ZtYTQ0MjM2dTRR?=
 =?utf-8?B?d0dSQ3RiaG1oTnM0VGlGV08ybGVJakRXdURCRk5CV2RMaERTYlErWkg1OWlQ?=
 =?utf-8?B?dUc4dmZzdDB5cHpQQ2pmQVAwYXpJdENIYWt0ZkZKcW5CelFMUGdxSFdjTFo2?=
 =?utf-8?B?cHV3MCtjV21qWXNnVFQ3MVNxdG1nRkZlMTVDclFUQ1ljZW9sem1TK1EvVUJs?=
 =?utf-8?B?VFpOWHV0NW42cjZGS2xqbmE5QTlzUmVvSlpmbzlSY0pQWmpiRGl0VGJTWGkw?=
 =?utf-8?B?TDFpa1N5aWZxVjVxVjQ1TDk1ZktUSjZra0hOb2M0THYycFdWUStxYTgwWkN3?=
 =?utf-8?B?WE1QTlJvc2pJRTFHWGk3aDFKVm11VHlSN0h1QmF3ZDB2SDN1WnBJb2RVc3Jh?=
 =?utf-8?B?eHh0ZWJGK1ZmZ2x3T3pCblR3RVgxbHhMUW56SHEwVk9MUjltcWI3WFJvaTJ1?=
 =?utf-8?B?YnFCYU5LSDhKSDFKZnkzMHhibUdGTlpaVThMbzVURFdPbTZUM2pGSWtSUW9l?=
 =?utf-8?B?SDVpd0htSjY4VUQ4Y29wZ002Q0lZR2lqTUo3YkoraTN5WG1DRmJ4d1FORXBB?=
 =?utf-8?B?ZFBUQWtCN1RDNlRGM3BJcHFnbWo2QjVTbzREa0JLc0EzTU5JNTVyK09Zbi9E?=
 =?utf-8?B?VkdQbWxsTjBhUnJzTXhNRHEyakZ1U2plUTJyL0xpdGJkRW0vSk4rSzlZdHNC?=
 =?utf-8?B?NFZ3bnpFM1FsYUJpRVBFOGhVZjJlMHJrY2cwa0c3WXJHTUlpbXB2YldQWUtB?=
 =?utf-8?B?RUY1L3J0VnVYQ1hYNUh0SElpWnBqaHJpZ1ZTR3BXWksvNEtMbUVjanBjZlR1?=
 =?utf-8?B?aWxWRnhMSnRaTG9uZHBoY1VOZmkyTFFPcUdEczVueEs2YWRGdEZNTkVJRzlk?=
 =?utf-8?B?Rk1JN3I1UmEvZWx5WXg1YWxSa2gzMS9wRlFBYk1Qb3FBcHAzNjhkdmdJR29E?=
 =?utf-8?B?UnJ4cHh2NGM1MTVQZVlMcXVXeXBrVWpBTVllUVd4bzFlbCtHK3Raa3ppSmx4?=
 =?utf-8?Q?Lvifn0aAcqKyTpjSNo9S?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHpUamFlSFNRQXozSm9XRDRoRi92QnQ1MFQwQlFWTjJJRXdFNCs1a2Iwa3Qy?=
 =?utf-8?B?L0lmWjEzOE5kL1RpQk1NWjNqYVAzWGlPdEF5K2JZVzdSbHpyeUFKRWYzU2pI?=
 =?utf-8?B?ZFFVekhVTnZUNnJ6elRCYkUwVGVMZTdMZlVlTGRlQ3lhc1R0OE5MSHFQVklt?=
 =?utf-8?B?ZXFnR3VVckVRODcwWUx4ZEZ3KzdxTWpRMHloQlFlQTB5ekpMVEJUY2U2VENY?=
 =?utf-8?B?OGduQ3Vua0U3cU52ZExxR2l0cG1rQmdDZG5GUzBHOGNSNFhJd3pKMklZSnBP?=
 =?utf-8?B?UlNSZk5taW1HK2NpYUZHclFKUUd1Y2FCYjN6a2EzeFVuc3RhTC9Ubk5DNzJq?=
 =?utf-8?B?ZFBIOTloUGlGWjJVaitGTmdMellDQmQzd3hBRjF4Uit0dTlLNmhjSWFvN0xY?=
 =?utf-8?B?WDQrWWhzemZ3clV5V3huem8zNElxay9XNUUwOWEwQzBFQTFINGpndVRqcEZF?=
 =?utf-8?B?Nnh5YkVNdWNUZnAzdUczWTg0djNLbU1ha3NCNi9yd1oyUjdKa3JOR1gzemIv?=
 =?utf-8?B?T3JMaEFqOGtveDFEUUQyVnJCcmlMaXZlNVpkY0R0OEtlQnFtMncyU3c5TmJx?=
 =?utf-8?B?TVNwcTEwanFKeGRNaExkMXBqL3BVZDJmbWZjano3UFBCZ3BaaGJBR2dsYmNI?=
 =?utf-8?B?aFl3ZDlvcWU1S3NBVG1rYU55cUR5S1lUUkRuRmZFQW1xVHJ1aVpudmIvcTMr?=
 =?utf-8?B?b0dVNGwzTmFDV3hVMU4xazlUWUZ6Nkh4K1UwclVxaFpKTGpmdG54elVKUitP?=
 =?utf-8?B?VG44amw3RUJmajRiVXdncE9lYmU2ckN3SU9OY2lkajkyY29aYWNQWkV4eDBu?=
 =?utf-8?B?TXhYMjJTUVRoU09YSGdwcFFFaTJWK0FnamtHamp0S2hSLytFNGR6WThHZWg0?=
 =?utf-8?B?TGVDRHVnT1RQQjJnUTIxTWhnc2dNVmRPUnZHd1hSdmxxQ0ZNN09YOC9sOURR?=
 =?utf-8?B?bWtKTUtpWEExbDZxN2JwK3dlV1U2WkNVdW1jemtSOERLQzJCSkM0dEQzN3lQ?=
 =?utf-8?B?M0xQeS9DZzFPT21HVTg0TmVVNUlLalhEVVRSb3FsZDk0YVRkTU53aDVSWDdK?=
 =?utf-8?B?TCttMmRTcWRUaW5jdFJqV0wzUno2L293VTRxQzRBUTB2Tkc1S214UEdFTnNB?=
 =?utf-8?B?ZlpqZ2hZWCtPNXo0Tm0zZGFubXhhMS9NczRIUjlScmN4dzZxeGZxbWtKSXpW?=
 =?utf-8?B?clZJY2dHQytwcUxiUnJiUFduNmFrdVlReE5XdmlqN2N2T0xmMDdiU0tsaGpR?=
 =?utf-8?B?bkpVNWoybHRKbkdTeTE0N2ZBTXpaRkdwSVBFRWJIUXoyVUU1OTVZTFBDY2ZW?=
 =?utf-8?B?WGxLcGZYS2NHcnc0QjM0N0h2ZVhOOVcvSlFCQ2tiSkRZQzkvcElCNFRBVDg1?=
 =?utf-8?B?QTZFTnNtZGRTVDhUVk56SkpLdXJiTEhCMW5OWndFUndxc2F5V1dNRmVWclNO?=
 =?utf-8?B?eU4yYVRrSEZ5Y0p0YUd6SGZma2xxTkZmdGlUaXRXcFFCa2xzWE1Dd2luZE9k?=
 =?utf-8?B?czBhTWxtSngyN3YxOUtaY2J2d0sxa2ljU3lYd05Oa2p3Vnliek1xclpvTFph?=
 =?utf-8?B?RHEzQjUxc1REcGQ0WFdPdldkcTRLWG9lWnVFVExLS0kzOThVWlBwaW5WNGR2?=
 =?utf-8?B?cXROcHQ4Yms4KzhrUWUwcUh6ZWc4RTRlb3FqNERXMXhZZkhMbldjWlUybzBD?=
 =?utf-8?B?Wm5FdkFlYnUwNi85S24yRzdic0ZESlFEMjB6SlBRV08xTHZmNy9COExVY1ox?=
 =?utf-8?B?d1NUQVloNzRkN2NXY1BRc3RTcGZRSmxxVmtFRmlzUkNIa2czN0ZpQmk4T1Ri?=
 =?utf-8?B?b1JWcURRYXhOM3BGQXAxY1NCNlpJS21QaVFMWDFZM3JROC9hQ1JJa1pQRy9I?=
 =?utf-8?B?U0RIc3d4ZjJ5WndLNW9tbjMwSE1KbW1BTXp6NDR2Z1dNSFE9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 9084bc13-0d91-416d-abf8-08df57aada9c
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:19:03.5305
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB14093

If restore fails, the netdev stays registered, but freeze has already
freed the queue arrays and removed the CPU hotplug instances. Reading
/proc/net/dev then reads the freed rq/sq, and unbinding the driver
removes the hotplug instances again and oopses.

The netdev is only detached in virtnet_freeze_down(), so treat a
detached netdev as already torn down in freeze, remove and close.
remove still resets the device.

Clear rq, sq and ctrl when freed, and check them in the callbacks a
detached netdev can still get. Refuse XDP TX and XSK wakeup while
detached.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support =
S4")
Fixes: 8017c279196a ("net/virtio-net: Convert to hotplug state machine")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Fan <fan.jiaming@hotmail.com>
---
Found while looking at the virtio_console fix for the same failure:
https://lore.kernel.org/all/20261211042721.28865-1-physicalmtea@gmail.com/

Reproduced with failslab during a hibernation test cycle
(pm_test=3Ddevices) on QEMU virtio-net-pci with KASAN. After a failed
restore, stats reads, ip link up/down, unbind and a second hibernation
cycle run without warnings.

Not covered: readers racing with freeze, and XDP/XSK across
hibernation.

 drivers/net/virtio_net.c | 50 +++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 8 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9e12e7..5372e226070b 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1508,7 +1508,7 @@ static int virtnet_xsk_wakeup(struct net_device *dev,=
 u32 qid, u32 flag)
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
=20
-	if (!netif_running(dev))
+	if (!netif_running(dev) || !netif_device_present(dev))
 		return -ENETDOWN;
=20
 	if (qid >=3D vi->curr_queue_pairs)
@@ -1638,6 +1638,9 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 	int ret;
 	int i;
=20
+	if (!netif_device_present(dev))
+		return -ENXIO;
+
 	/* Only allow ndo_xdp_xmit if XDP is loaded on dev, as this
 	 * indicate XDP resources have been successfully allocated.
 	 */
@@ -3616,6 +3619,9 @@ static bool virtnet_send_command_reply(struct virtnet=
_info *vi, u8 class, u8 cmd
 	/* Caller should know better */
 	BUG_ON(!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_VQ));
=20
+	if (!vi->ctrl)
+		return false;
+
 	mutex_lock(&vi->cvq_lock);
 	vi->ctrl->status =3D ~0;
 	vi->ctrl->hdr.class =3D class;
@@ -3721,7 +3727,7 @@ static void virtnet_stats(struct net_device *dev,
 	unsigned int start;
 	int i;
=20
-	for (i =3D 0; i < vi->max_queue_pairs; i++) {
+	for (i =3D 0; vi->rq && i < vi->max_queue_pairs; i++) {
 		u64 tpackets, tbytes, terrors, rpackets, rbytes, rdrops;
 		struct receive_queue *rq =3D &vi->rq[i];
 		struct send_queue *sq =3D &vi->sq[i];
@@ -3855,6 +3861,9 @@ static int virtnet_close(struct net_device *dev)
 	struct virtnet_info *vi =3D netdev_priv(dev);
 	int i;
=20
+	if (!netif_device_present(dev))
+		return 0;
+
 	/* Prevent the config change callback from changing carrier
 	 * after close
 	 */
@@ -5685,26 +5694,30 @@ static void virtnet_get_queue_stats_rx(struct net_d=
evice *dev, int i,
 				       struct netdev_queue_stats_rx *stats)
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
-	struct receive_queue *rq =3D &vi->rq[i];
 	struct virtnet_stats_ctx ctx =3D {0};
=20
+	if (!vi->rq)
+		return;
+
 	virtnet_stats_ctx_init(vi, &ctx, (void *)stats, true);
=20
 	virtnet_get_hw_stats(vi, &ctx, i * 2);
-	virtnet_fill_stats(vi, i * 2, &ctx, (void *)&rq->stats, true, 0);
+	virtnet_fill_stats(vi, i * 2, &ctx, (void *)&vi->rq[i].stats, true, 0);
 }
=20
 static void virtnet_get_queue_stats_tx(struct net_device *dev, int i,
 				       struct netdev_queue_stats_tx *stats)
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
-	struct send_queue *sq =3D &vi->sq[i];
 	struct virtnet_stats_ctx ctx =3D {0};
=20
+	if (!vi->sq)
+		return;
+
 	virtnet_stats_ctx_init(vi, &ctx, (void *)stats, true);
=20
 	virtnet_get_hw_stats(vi, &ctx, i * 2 + 1);
-	virtnet_fill_stats(vi, i * 2 + 1, &ctx, (void *)&sq->stats, true, 0);
+	virtnet_fill_stats(vi, i * 2 + 1, &ctx, (void *)&vi->sq[i].stats, true, 0=
);
 }
=20
 static void virtnet_get_base_stats(struct net_device *dev,
@@ -6188,10 +6201,16 @@ static int virtnet_xdp_set(struct net_device *dev, =
struct bpf_prog *prog,
=20
 static int virtnet_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
+	struct virtnet_info *vi =3D netdev_priv(dev);
+
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		if (!vi->rq)
+			return xdp->prog ? -ENODEV : 0;
 		return virtnet_xdp_set(dev, xdp->prog, xdp->extack);
 	case XDP_SETUP_XSK_POOL:
+		if (!vi->rq)
+			return xdp->xsk.pool ? -ENODEV : 0;
 		return virtnet_xsk_pool_setup(dev, xdp);
 	default:
 		return -EINVAL;
@@ -6384,6 +6403,9 @@ static void virtnet_free_queues(struct virtnet_info *=
vi)
 	kfree(vi->rq);
 	kfree(vi->sq);
 	kfree(vi->ctrl);
+	vi->rq =3D NULL;
+	vi->sq =3D NULL;
+	vi->ctrl =3D NULL;
 }
=20
 static void _free_receive_bufs(struct virtnet_info *vi)
@@ -6604,8 +6626,10 @@ static int virtnet_alloc_queues(struct virtnet_info =
*vi)
=20
 err_rq:
 	kfree(vi->sq);
+	vi->sq =3D NULL;
 err_sq:
 	kfree(vi->ctrl);
+	vi->ctrl =3D NULL;
 err_ctrl:
 	return -ENOMEM;
 }
@@ -6646,6 +6670,8 @@ static ssize_t mergeable_rx_buffer_size_show(struct n=
etdev_rx_queue *queue,
 	struct ewma_pkt_len *avg;
=20
 	BUG_ON(queue_index >=3D vi->max_queue_pairs);
+	if (!vi->rq)
+		return -ENODEV;
 	avg =3D &vi->rq[queue_index].mrg_avg_pkt_len;
 	return sprintf(buf, "%u\n",
 		       get_mergeable_buf_len(&vi->rq[queue_index], avg,
@@ -7233,8 +7259,10 @@ static void remove_vq_common(struct virtnet_info *vi=
)
 static void virtnet_remove(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi =3D vdev->priv;
+	bool frozen =3D !netif_device_present(vi->dev);
=20
-	virtnet_cpu_notif_remove(vi);
+	if (!frozen)
+		virtnet_cpu_notif_remove(vi);
=20
 	/* Make sure no work handler is accessing the device. */
 	flush_work(&vi->config_work);
@@ -7246,7 +7274,10 @@ static void virtnet_remove(struct virtio_device *vde=
v)
=20
 	net_failover_destroy(vi->failover);
=20
-	remove_vq_common(vi);
+	if (frozen)
+		virtio_reset_device(vdev);
+	else
+		remove_vq_common(vi);
=20
 	free_netdev(vi->dev);
 }
@@ -7255,6 +7286,9 @@ static __maybe_unused int virtnet_freeze(struct virti=
o_device *vdev)
 {
 	struct virtnet_info *vi =3D vdev->priv;
=20
+	if (!netif_device_present(vi->dev))
+		return 0;
+
 	virtnet_cpu_notif_remove(vi);
 	virtnet_freeze_down(vdev);
 	remove_vq_common(vi);

base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
--=20
2.56.1


