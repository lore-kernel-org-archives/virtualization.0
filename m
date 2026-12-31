Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798731068;
	b=FwfG93/HOVQDcMeSc59br46JfsJaJdKgtyvAN/AO1rW19Bp5ynOggrj23Em4+vBNYWTQ
	 t2vGuXHaT0n8J/2sMN7sDhHNFyAlISnncPv5XMhBvAZk7rcqE4u0RzmC4A6mvDqpuiq9r
	 /1toWpuZCjjizh3+d5YFxXdoMM+oKIOpUPUxFXSXetu5qf4Ws0RSoy9X/De1Yq3UfZa4x
	 oV6jrrIS0Yoll0+HdImLviKspoKJQ4vp23XAXUFWWPdw7+UxqMyOoNWCo+8olO/mbc4Yi
	 7sMlihvmqBwtyvaWeg613Jfo+8/CmApCJqLF3QewRIvhIiFAJj7VX1Z/g4waa/GqkPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731068;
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
	bh=WuGcnrDvjYQ1uJdjNNI1hnu4KNP1vieniUy2iKbiGT0=;
	b=XxehI4bWqV3pTLc7PpSJoHqoljxCcUv4ck3Qqq4H/EVTqCsJLPnudml7ECPn9YSsevv1
	 Bkywm7X5aB7JdGcRgm4R+2GiYC9VjRTvMyGj+Z2UmAoKhloJwnNybs8WjKTF3fLilL8Vt
	 RT5vZg7xpv/xeHaE9YIBxASERnGUDN/QArHaT9v6elO3xWye2yTNVpYzOsLaS5G1RRrCU
	 rJ2Dz+n0aSvMJq+tZ/u2q+DqY4ceioLP9zCbOrmTmkbUCa9s0s7SxzH4x27b31pT1RV8i
	 7R9mrnPoyh9z/E1oc4asNJ95KnVKq5eHc/Ed5/dcW0bKIsuMzQKokO0JqS+fv6iZ9vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="O3Lqe/6c";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011035.outbound.protection.outlook.com [52.103.43.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BE6606A685
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 15:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BE6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=O3Lqe/6c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vmD5WM+FES36aTo8Ma+RJcXDz0oIqaY3uZhSKO+fE6xMZC5UhavErs8yg/x5varU1tjFugvSjFN5zfjGR+NVsap/a5fknwM7KV6Jpohi2IF4eYaSByQgfhzX64+nMbZt5yvAPvhxCr7T+EIEzD9jGLWIgUS3fcklYWVokr47sWSwPmPA3c5m2go+OmvKual3npk92Gmii1HoqhGpluwQ8j0F9swCAKKQrxMJHDLogK3xzsrjXMQ1cKHPqfu/NkB+k2dxFRXh3z5B7O5TQbS3255rEBMmmicqjyc6IRz0NSvFr8oWjlEk9WehMoPJIrwrDc8/czAxRE2aUdoUVTI8UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WuGcnrDvjYQ1uJdjNNI1hnu4KNP1vieniUy2iKbiGT0=;
 b=NAMzgtHFnhMN2BHSo1FmjBKEWl/suOy1yE8aTVqV4TI+tZyfD6tPwGfWIi5zK/gIoMtgHrn/qmw7RxZuRJSJKWDo8IJtkuwiT/+544F7vXepVYRCQHgbQzPkzO7nVNl0yrE3/xjxJVUENf5wT+Tqh/v3yn0t39zlBpOdZdBe0R2Ln2s5uRtg4/EuGMgsyuNHN0Bm3t3Url3wJyHtchemn7mxVytQZGX/NEsN+5PoRV7qHwZYTdkuc6zuyVO5rOLK+Q452uHgKwQvpeTt8robBehSMb8KwaM0q979wuORmDI/i1FyeL3GFZohnAU/Rfzvh5ATnX1v+9QUL3+8/AxQlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WuGcnrDvjYQ1uJdjNNI1hnu4KNP1vieniUy2iKbiGT0=;
 b=O3Lqe/6copN6ifV4gclvOSIVo+Piv7/1R+b7IZsQt+CKvCvzFxpJyqkIRHJZpaJ/bSBHw5sLwYx02RSZwfm2FaHJeRMMzWtICSxr6/q1eI4PYADFRgUJU0eY+19Dt4ZbU9kk5XdtdKsyCtYX0G8EG2Xm6I71kHhwEfwswJKcJUt/D+gTRfirFcj2uMshwu6Di9/7k1IDuHz2yNMr+hQWzUKUENW87VucchMzzP3dr4WBL33JYARJ+PPJ5aDGOZhHgmYJGy/wF88vre/m6P9SFWvECMFgQK8ViA5vXVlhO5o6N3AvIV4ttH7TitCBw/e8aX36FZfe/50YveIO9EooSw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSCPR01MB13699.jpnprd01.prod.outlook.com (2603:1096:604:380::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 15:31:00 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 15:30:59 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_v2_1/2]_virtio=5Fnet:_do_not_count_?=
	=?us-ascii?Q?XDP_queues_without_VIRTIO=5FNET=5FF=5FMQ?=
Message-ID:
 <OS3PR01MB1025123589AF82B6503B4D6E9E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "=?utf-8?Q?=C3=96mer_Mete_Kaya?=" <omermetekaya0@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Alexei Starovoitov" <ast@kernel.org>, 
	"Daniel Borkmann" <daniel@iogearbox.net>, 
	"Jesper Dangaard Brouer" <hawk@kernel.org>, 
	"John Fastabend" <john.fastabend@gmail.com>, 
	"Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"Stanislav Fomichev" <sdf@fomichev.me>, 
	"Andrew Melnychenko" <andrew@daynix.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>, <bpf@vger.kernel.org>, 
	"Dust Li" <dust.li@linux.alibaba.com>
In-Reply-To: <20261229175058.577998-2-omermetekaya0@gmail.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
	<20261229175058.577998-2-omermetekaya0@gmail.com>
Date: Thu, 31 Dec 2026 15:30:52 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SE2P216CA0101.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c4::15) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <a1634407-079a-488a-bdf3-359abe289490@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSCPR01MB13699:EE_
X-MS-Office365-Filtering-Correlation-Id: 0662b458-65a4-44cd-cdc3-08df6753123a
X-MS-Exchange-SLBlob-MailProps:
	ZILSnhm0P3mCYd7/icPJlj+s+m08RC6ktUPY8a5ewX858gouVEFaZXdxLxgnCi2rd87wVdg87hCneHeLJi/ixDEAPx+i3a4Zd1Q9e7VfFqRryo/EO4huh6NY/ZN5pRrlUv4nx0Xng8Uz6M/L2N/mk4DzVtS8l0tfnX55MJiDBv/aIS30nrqa26AkwZ0BURm1kRNl3NrbluJabxmt190Z57i58zUP9zWCUVZR4rnvy9yJR9X3pBPU9XyYeRW4Z20W0U2GsV2pgVwrKHFquNbI4aShV6v7/iid+iaQI9EGbTCBB7CiN7Tpi6Q3QXJfP3VYTl36n++1+InH5gPAkoGZ8lEe738oZTNGP6DwKZXmHtlvZm/N3OeleScjaHTeZ29K/F2UfK0JfYM33e4d4/ZlTTK4Tg3I02KL+Rol2s1CeZSBjHfbznuFlrcKu7YrhdRQtmpi9GYtB0DsjNngid8zgX3oUja6ccx0iyEMU6H2nXnN5GPeiTTplrv3z0rVIx192cZpfaiZILMiZCphp2LELh/fDFnh0/RvocfRJzZ95lFAJMONilZxHqvxxm8mvgAMEPqWy+B0mRLiVFgWTcPKqrxpQsMCDYPVBe6X/Gmp6sbI38kSOULGIyF2nxD/2tqKszg3zKl0R8DvfOgHTU4ejwbLCZqnzyB2RQR87lXm4pC3cJSbPojck2UJ+Y9zAStH37v20/+GWCNWdqe3PLxoNm/OTv1jv1AJI9TuU+hgQlxhIdekLOpwm+BYxp+yNf2nl5ipZwOSUKK8JKMPL8ZBvUly6tEG5s42
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25031999004|23021999003|15080799012|24121999003|22091999003|55001999006|24021099003|25010399006|4140399003|41001999006|8060799015|5072599009|19110799012|6090799003|51005399006|261223233016899003|12091999003|40105399003|56899033|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Wit6b2dTd3BoYkFxY3o4d2x3bXRvM0UySEZrT2xxSkdsQmtPMlN4TDllRWcx?=
 =?utf-8?B?Uzk3OWtKZVNzU2JwRkE3OWIvUkpHQWZwK1dRem5XZE05QW9ML2FvT3JtQWJi?=
 =?utf-8?B?WkRvZFJwRStTOHdiRHJWRHJrNjgzbWh6N3pmTGROZGU2bWxTSW15MGlqWmlz?=
 =?utf-8?B?L2RXdnVMMm44MENsUUY1QjJ6VC84Z0pmdkprQ2VrVWUyK3poMjVJVjNXaVA3?=
 =?utf-8?B?U0tQVUdibjNTSHZ6QzBpVWx4b05TbE1iYVlOLzhzOVJqS0hERko1SHF3NXQx?=
 =?utf-8?B?ZFZ4MjFSQUxSL0RWcVh6Qmo5YmlQMEZpNTcxUmtmTUFWZEVxSmtPSWhjQ1h4?=
 =?utf-8?B?dTMyQS92em9HWlVRZThIM3BVQVEyVEdWRFcwQkZWZlBHSDNRT2h4WGVVcHJX?=
 =?utf-8?B?aWxZQW5yMGZhajRENEpNOW5IdlMzQnNiTVY4M1FsMTZFS1lFQ3huZTZQbHhv?=
 =?utf-8?B?NlV1OFFjRGFQRFVLSjhOZUVja3lhQjBtOFkwQzlhTTMvaGhtcDdVRUhTR2FH?=
 =?utf-8?B?Z3I4b3pVUTVrM3lZRmtNTHM0VWZ0NWZhSVFFTHd2TkhpNFhnckZiQS9kZEZu?=
 =?utf-8?B?ZUdwLzdZZGpZUTVXUmpxU2pjbkxRK3g5ajFPeGdaSldzVmZNTC9VRWlCQ2dK?=
 =?utf-8?B?b3huam9oYS9QOXU0ZFdlQ05Jd0x3cDR6eGozNk0xVVdVaHVmZXhlNDJzcS9p?=
 =?utf-8?B?R3l4WGRWcERWU29JK0dFR0dkNkh2YUFubjBySDFxMHdiR2QvN0E5TW9CU2h0?=
 =?utf-8?B?emFnbk1FaE9LZmJSbG5Scm82eFJrV1hhSFFNTDJLL1dWaWR5K1JvSTVFWmdT?=
 =?utf-8?B?TFlubnROaWNmNWowbWo2a0dzSzdhRHhkMjJxcStnSUdRZTVZNTZDSlZ6MDVr?=
 =?utf-8?B?S3g3cEZ4ZE55TlkxUzBCUUp2aWdXWkhsRFU1MHJsOEt3QXlYQTZISWdFdDNa?=
 =?utf-8?B?cHVIRVhGQUlWS3Z1aG8wVkZoeFdCT1pwTlByODljRlpIbVFmckVSL25xdzc4?=
 =?utf-8?B?QVdpVjZUdXQxRlkwbFlvU2pGSCt3eEV4K21GcTdlakEvQXYzUnFpWGNiVWFZ?=
 =?utf-8?B?QkJqcWZTTURSc0NXNWJ1UXJOWVV0dmQvNEUxeWpTekQ1ZTU4V21ETWNYSDJo?=
 =?utf-8?B?aVJSMWlqQkxPVVFYRm5wZmwrRUl0SnpVSlRrblR2aHVWR3psa2ZRMEQyU3ZO?=
 =?utf-8?B?RUJEU0NjYVhaWEVqalk0T2kzTXlKL1U2Z3VZUS9FZ1pZNW9nTTl0SWt2NjdR?=
 =?utf-8?B?UkJGSUMxRU5mQ3NzdTUyZzRBVmN2aFZEbnJHVGo3ZkdwTGtUNnZlUzUxV1Nq?=
 =?utf-8?B?dWRpVHJGSWRGVjFkZHkvR3NIb2psNTdxWHZlY1FrVGRzbkFrVFFVQmtIMFAw?=
 =?utf-8?B?eVBUbmtkRVhUR1hHYnQ2cXlRa0R0TGhqVG5HWDJRYXhNemtQb0paM0ZDallr?=
 =?utf-8?B?VWtuQm5hUzVqL3lxQkNhZ0NVcHJKRWQzMlphM1NhbndQamhvTHBvZS8yeUpr?=
 =?utf-8?B?VTRlQkg1QVFwL0E3L3F5SkhYYU42dlRxZGhoZnJvd2p6ZTUrUGpINDZNK0tU?=
 =?utf-8?B?emlVQT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VVU3RnlYeWJ0dE84UGhjUXpFRTI1bWhYa1VoMVNRTTF6ZEdXNG5GQk9od290?=
 =?utf-8?B?R1lvTm5LTExmc1pXblk1SXpQU2NQenEvODc2T3NVOVlMNmpjYjk1dHZnUloz?=
 =?utf-8?B?UFVSZzl2VGVjOEFuL0tDdzNzeGpRQ1poRGNCblVwM1RhUU4xOVB4WEpRVlpm?=
 =?utf-8?B?MnY5T2N4TVhKbmV6RVlvMjkwMUxSdjZIcHQ1RlA0Q2cvR3JEejRQeGQrUjZa?=
 =?utf-8?B?RGhqc3h4b3R3UFFIaG5Eb0d1VmlNRmU5bmg4STJrd2Y0VTk4UDJmaFJBVGdN?=
 =?utf-8?B?aEdrZzVuQmN1a2wwSHRjOGpFZ1lwYURGd3hWWC9JMDZSUGtqbWYySWZsdkhV?=
 =?utf-8?B?c0JBR0lvQ1EyS0xjTFQ4K3VoWFVQajh3RkZVVzhERjlmL2dFczhINWd1ZUJ2?=
 =?utf-8?B?cmlPRUU4VHdGdzFIYWF1Vk00MkdxbmhJck1jQTZ1VG0wcnZXMjQwT1lKLzA1?=
 =?utf-8?B?ZktHVGpjZG1xOVlBY0FYMDhmWXVZUlZtUDJ6OU4zNFhVVXRjc3JHZ3VSWFdE?=
 =?utf-8?B?R3hoZU5RKzVQMDQ2NU1zTUIvYlk0V1VwWkxaZTZUOWcrbktxVkI5c3BEVEY0?=
 =?utf-8?B?WWlOaE9PbkdBc3BpSzFUWG5KZXgvUDNBQmRFaEliMUh0N0s3ZW56OTRhL1JD?=
 =?utf-8?B?dGx2UExoVlBLd3NuVVhNR3h4NTdLYk5sK1drUkdZd3ZHZ0tsRHorT2c5NlZT?=
 =?utf-8?B?SjJPMEwyRGw4SUo1aUZiOWRhbFdzS1ROZm5naXErNW9ybEs5YWk1NHlMRWxM?=
 =?utf-8?B?aUpKem1TREl5NlVPM3oyMy9zdmdhMFlWRFduZWptT2M4SW1odmpwSml4bnlk?=
 =?utf-8?B?WHg0cFBCYzN3ZitHL0hTczBrZWgyeEtDazNGUVlacnZYZkNSV3ZwK085RFVx?=
 =?utf-8?B?cDhUV1Q2S0lhakdFaEpSZTRMMjlFUVhNR0licTVQVnRHbE1JemJrQWdVZHNI?=
 =?utf-8?B?RDlkSXdLaHJmRWpYLzVDdVhxeW1XVU5iVGVmNHMzb2lDWmZSbENWd3pQQVRU?=
 =?utf-8?B?dW16YlJpelhPTFdQMFVZalhlRTlGZDJzYjVTbU9HckxTN0RWdHJHbGZrSkVy?=
 =?utf-8?B?cUpHWFpOYktNY012WTBNTG9YVGxTc3h4QWF4OFhVSm1pdFJGclJKRnRzeFNH?=
 =?utf-8?B?UWtMd3h1TEFYR0ZvbW5QMW50cFQwSytzVlN2Tkl1dlFJcDNGS1hYaHRmM2I0?=
 =?utf-8?B?YmdBZElyOHhNR3QxMlQvV0NROFAzdC9lQ05SLzdBWTJ2dDY0ODlBRFRnWmJq?=
 =?utf-8?B?dnIrcUhlSmNmRlN4RlB3UW5EbTJ2QlFIT1BnYzFiNUJNeGprN2JnVXFmUGJj?=
 =?utf-8?B?K3k2ZWZtL0VZeEJYcU1ENU1maThpa0FCUE9WZlAwMkdwRDVwdEgwYlZNWTN5?=
 =?utf-8?B?OEZJVXRWNmR4SlNXMEgxWnRCV1UvZFJ4R1Q1UGFEUFJwNWI2Z2cwZzBoVVY4?=
 =?utf-8?B?Q1dyQ2pkdVVDUUV2dllsUDlQSkNvenJrV1o1eHladHNubklwYWJ5U0NxVWFB?=
 =?utf-8?B?MnNDaTJWK0YxUFo4YUQ4ZnNKVnRMNXI4b2IzOVR5eWM5bWp6NENDQlViZlpI?=
 =?utf-8?B?R0V6eE1meENmaWJMMGdXQ0ZjK2hXaTgwUHI5VzZCZDVZYzRYNzR2c1p5a0VL?=
 =?utf-8?B?L1dXaWFSekhTMlJpSzk2d0JONDd0eUJBbFV2SjExd1RsSTRNQ0toNWFHdmhj?=
 =?utf-8?B?U2NuNnZKVENVakZ2NEpTaXA5V3ZvQkZJMGczN1hLMmdndVAwNFkyd2FnZzZn?=
 =?utf-8?B?Z2NLb2M1N0xQMjJsYUpHOEszaWFpMVByYXE1TzR2TUc2N0cycnpiWTlIcVlY?=
 =?utf-8?B?dW1TS014MnZXNjJ2aGFuSFNCOTMwcHR1ZVBoaHNqM0h2aHNBbkpyNVR5c3JJ?=
 =?utf-8?B?SWgvUnB4M3FtYTBrK1FFWk9IV0w1V0ZJOXNGQ05iNFNpK1JsSFFQZVNQMGM0?=
 =?utf-8?Q?E0KSqrRLQx7hf2H8qvrwXw9gf23pK8+s?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 0662b458-65a4-44cd-cdc3-08df6753123a
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 15:30:59.8063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB13699

> A device can offer VIRTIO_NET_F_RSS and several queue pairs without
> VIRTIO_NET_F_MQ. virtnet_set_queues() then returns 0 without changing
> curr_queue_pairs, but virtnet_xdp_set() still sets xdp_queue_pairs.
>
> is_xdp_raw_buffer_queue() then takes regular send queues for XDP queues.
> They are not cleaned from the RX NAPI and stall: attaching XDP and sendin=
g
> regular traffic triggers the netdev watchdog on queue 0. The next patch
> selects the XDP send queue by xdp_queue_pairs and would then also skip th=
e
> tx lock or index sq[] out of bounds.
>
> Share the regular queues if the number of queues cannot be changed.
>
> Pointed out by Jiaming Fan and Sashiko in review.=20

hmmm... What I mean is, that virtnet_set_queues() finds there is no MQ, doe=
s nothing, but returns 0.

Maybe this is the root cause, right ?

Why don't we fix it there?

And even v2 applied, on a mq=3Doff,rss=3Don, ethtool -L has the same proble=
m

eg.
- ethtool -L eth0 combined 8 // succeeds
- ethtool -l eth0 // combined is still 2

> Reproduced in QEMU with
> mq=3Doff,rss=3Don, 8 queue pairs and 2 CPUs under XDP_TX, XDP_REDIRECT an=
d
> regular TX load: the watchdog fires without this patch and stays quiet
> with it.
>
> Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>
> ---
> New in v2.
>
>  drivers/net/virtio_net.c |   10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159..8c805c1f3f 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6110,7 +6110,7 @@ static int virtnet_xdp_set(struct net_device *dev, =
struct bpf_prog *prog,
>  	unsigned int max_sz =3D PAGE_SIZE - room - ETH_HLEN;
>  	struct virtnet_info *vi =3D netdev_priv(dev);
>  	struct bpf_prog *old_prog;
> -	u16 xdp_qp =3D 0, curr_qp;
> +	u16 xdp_qp =3D 0, curr_qp, max_qp;
>  	int i, err;
> =20
>  	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
> @@ -6140,10 +6140,14 @@ static int virtnet_xdp_set(struct net_device *dev=
, struct bpf_prog *prog,
>  	if (prog)
>  		xdp_qp =3D nr_cpu_ids;
> =20
> +	/* virtnet_set_queues() cannot add queues without VIRTIO_NET_F_MQ */
> +	max_qp =3D virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) ?
> +		 vi->max_queue_pairs : curr_qp;
> +
>  	/* XDP requires extra queues for XDP_TX */
> -	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
> +	if (curr_qp + xdp_qp > max_qp) {
>  		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and=
 XDP_REDIRECT will operate in a slower locked tx mode.\n",
> -				 curr_qp + xdp_qp, vi->max_queue_pairs);
> +				 curr_qp + xdp_qp, max_qp);
>  		xdp_qp =3D 0;
>  	}
> =20
> --=20
> 2.43.0
>
