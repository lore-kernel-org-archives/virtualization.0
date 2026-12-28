Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479393;
	b=2cOo8sG9/kcDiUoDhozZEElTDaLl1A73U6KdZy3TGVir7HBfIQ3WW2Q9GDviRF/Q+RPm
	 vKguhzEglLeBl+iH46zMTjjxxt51MZwk/2gURma8QIRZGPmDeUfkeTzeyXhIqX1ZYon6+
	 xhjCWRrjGPHvvLY9Mxgd3rdKF3D6qg4LIQbrOMu4KEbb5ey+JjBikTbqdbTPmgJRykw8l
	 qpQZz28Bdx7BDKunh1fPqKZyPaVTKIrKMI7lzhf8ot876w5hT7cnAc7tlcVjCLZOqzuY4
	 11YIXKJMYrsDejMihgd6VXn7x4AJ7UTG5IUkBWKQQimPyUVeug4L0ZEWDQWyRlJtCCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479393;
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
	bh=yOqiS7NdG4A6+heMZonGxVSGtIdOnpl/+rOX9FONWGw=;
	b=kOOtFm52H8uGUogKCdab/UNghdLQAbrKdxzTf23kezbOsCMMwrJ3a6VSM8hbDQvWvnFC
	 LDgdeVrQHdXdQBkGVvBhaR72r0DTJl0tX3mnyJ/7JgIJL6xTqAQFg1XDF+/8AHBhq8ni8
	 7S2MiF1ag7zi0bNdFHdbw1XE0J9SzHrV00IuyZD+AiJT3okQQFC8VJpS6E8Z8atQzyBpx
	 e3W5wYhxjX1aBE8nkypYCjqPAyUv/tUiLYso7nllT7s7jvNIUKER4SF1ian57/ZlUcwwj
	 jVec7Shk/5kBXwZBMqDZfqBmHrEhEgpBNTWv8RalC/g7a4uGkmL2a8da1VKNJh5Swng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Jb26WT6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.0
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010000.outbound.protection.outlook.com [52.103.43.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A29606A68C
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 17:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A29606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Jb26WT6C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UL3po98576Qa8WhHRyCfDdQRC30lmiOGJjAa6o9yj1ew+HihOZ26PEKw6eSbnV81oQ6OsDMNaeyzIDUNh49Bpe/PcHuUtmjFpAR5gNEtEU5ag5cp1ndNfjEpGwocI4hYehKHcAgGRI5ha1s8k5z7WWt3AM+1sAFz3aOWkFoISAxThX3sfnrHdBcIrDh0trHBykQS7MA8vdKnTH3xuB+S+EzbguyuEzelgIZEi6NONDwYh7ACehzbosomVn5Ldv6egSgtzaJD9/E8ZaVzUgXQ77jnCKqjpq89u5Tcq841GmheEy/6TILbYAiadMKcY7TQCZkBYud45yeAEcbph0fa2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yOqiS7NdG4A6+heMZonGxVSGtIdOnpl/+rOX9FONWGw=;
 b=iiYo2cFNis8BDMPwtjvx1OilkF43NwJ7zQYfkAyKSwNdPeR9bcV+RVISitz5zTvfY6KzuBk0slePad5nk7hoYKXrR56zBFgPGUG18od0ZSZp6G4kRR3L50xbG6qctXSkjq99RAgav3QOuOtmJwL0l6iFcreSwt6jkQix330FzOnD+AqeTyyj+tCXrXaSovyzpCO4cPH96wNyAnrvIPdRUQIZUpavwz7TQzqO7YruEhLXqCBzzy2V7GQ1QCKX2WRNVXM7PevHdpKh3rkldpi53dsFxLdrtOV1CESJKu1H1GMZbW2n01nU4W6BMftSQuRl7F2kxkOa1uxSSuCalvVsPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yOqiS7NdG4A6+heMZonGxVSGtIdOnpl/+rOX9FONWGw=;
 b=Jb26WT6Cf3dep5uDSZZAM87v/hAX5Q2ykaseGbFKlCuWA74ZAzk2g/M6Wtko/vDbuxZrXtU+0Q82jxdGGc8m1VF7hl8mGVaPIeIg6dJtpEIUwwaqNrXEyWphKE0VTJz2ECtQu6PE90Aavddxk2wx1dPRtLpjBs70yvdP62qmZkp33SLpu0VG+FXkyRj7K2AdgXKMdAxt3Zg5jE77/ANUxK5vcoZyj21ZFJPboYcmSq/4+FONmllUCXveMqpvxxsHyQ1GcmN89G8Cs4gSquS9ntxXcJUYaA+Wfrng+9rqOwTHzn/E384FE4MbrcU1Gs1BKjjbILkDd1uU996PRLzMtw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS3PR01MB6967.jpnprd01.prod.outlook.com (2603:1096:604:120::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 17:36:24 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:36:24 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH net] virtio_net: fix out-of-bounds send queue index for XDP
Message-ID:
 <OS3PR01MB10251D7D663873D960E2E1D87E722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
	"Dust Li" <dust.li@linux.alibaba.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <20261228145343.299794-1-omermetekaya0@gmail.com>
References: <20261228145343.299794-1-omermetekaya0@gmail.com>
Date: Mon, 28 Dec 2026 17:36:13 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <2ad173e5-7123-4d2a-ac51-79ec378314a7@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS3PR01MB6967:EE_
X-MS-Office365-Filtering-Correlation-Id: 47f3a661-93bd-42a7-4d6e-08df650917e4
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|25010399006|4140399003|24121999003|55001999006|23021999003|15080799012|22091999003|5072599009|25031999004|6090799003|24021099003|19110799012|41001999006|261223233016899003|12091999003|40105399003|52005399003|56899033|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TElrZUUvUkp6S05QcENDMktsMWQzd0R3UStmTHYwVnlJZ0QyRnowRXozQ2Zs?=
 =?utf-8?B?OXNwcldjRHpuMUNNZ29aZlgzY3lLdFZQZ05CYmNTZDBSUkQvakd3eXR5UzNl?=
 =?utf-8?B?M2VpTVBIUUd2UHlVY2t2OFpSQlVqRE0vYXRwV0VZWWw4YTdEc3lVSi9QSWE1?=
 =?utf-8?B?LzRydUhpekEwbkkrUTZFUnA5OThhVHZXTE5xWmc2NXhWYThlaEJKTVdGK3M0?=
 =?utf-8?B?WjZzbFpySVFqY1gwZ2lVSzRUcVU5OE5sckQrOHE4UmxwdS8zUkh6aEd0SnJ6?=
 =?utf-8?B?RTZHOEFFZnJ2RnNoQmZ1U2h1dkxrUUVEdGlaMW9sQmR4a3FkNUgxVk42YnVa?=
 =?utf-8?B?VDZqOG10dktPNVV5dDNoYjVWY0xzVk9JazVKUXQ2Yk9mTmZhVXlEOUhvMFc5?=
 =?utf-8?B?WmtkRW1xeXVMUnZPL25vSThhcWhiNWd3K1M0ZEd3cE9sdG9obkFnUXZHdmIy?=
 =?utf-8?B?U1JPMlNBNzNRZUhSYW1OL2IvSjBpc3E3R0ozZ0llNDlWaEJEdGhvWDM5QVZT?=
 =?utf-8?B?M3psQmQrelNmYktZZ0JKaU84anZsRGE3VWdSU2JCaC9mNGdTaUhsazlIR0lN?=
 =?utf-8?B?RW9CN3JzdnlIS0drYnpaZjY0c212M0ZPSGtTSE56S054ZmNMb0JTcU1JV0Ir?=
 =?utf-8?B?YktXM1pvL1F1ZVVjZmQxRWsrdzdNUVd0bE1meWVQRlFXclRQWkFRWmFmSXMv?=
 =?utf-8?B?Q1JNQ0RtSlZGVjh3a05BWVcwTjBsRnlrekFaVVE1aXpaTS9MWHlBMitYRE0v?=
 =?utf-8?B?RFdMSWE4S21lK2JuOHQ2WUVZNWJacUk4Wi9MM1hnOWlPVG4xRjJha2RWS2dF?=
 =?utf-8?B?R09NZ0ovOVhlajM2K2RBdjExdmd5QmFEOVFYeXZIbFRpancyUFBpa3dBWTUv?=
 =?utf-8?B?Q1lKY2tmMFI0V09lRWF0R2JsK09ibCtVcEhuK0RPNXc1Q0ZoNjNEVW0wdWdB?=
 =?utf-8?B?RlpJWnVGV1prQU9vblBaeVIzeWV6ZFhqZ2tCQVdOUnNYZnJ1WGY1Q3lmTEds?=
 =?utf-8?B?MlczVzlsSWFLZ2FVTDFjRFBOUlloc0d3bkNobE9RQXIvd2pFazlBRFJGVmVB?=
 =?utf-8?B?SmJoOFc0TStaaS8weFpIZEpxZ0gzTHppL3JITGZQNGRlUnpLZm9lSnBrbmNn?=
 =?utf-8?B?VG9mSEt4UEQzWFV1VHJNZWl4dDVscWFtV1IwU29mZmpQWDNWZFJIRnBMa1pi?=
 =?utf-8?B?b0pzRFYyeno1WmVBNHQ0Wk1JOXFLOE9iNm0yWW05dmNESU9jTThReFZnM0J0?=
 =?utf-8?B?aUhIa2pveHc2cUNMUTlmd2wxYTk4YVNXanRsM3ZiM0RvendhOEN4Vk02NGFD?=
 =?utf-8?B?cTRhV0tycDV2aHppVnR0Z0JCUUNLekJtY2FWQ2tFSktYcFJDWXFuWEtSdlNs?=
 =?utf-8?B?bWhEVHlJOVl6MmI0TGgyaTlLOTJjU1duZEJheitMdEx6V1ZoaVdVcG1BZVEz?=
 =?utf-8?B?RzZEa0hkWVRPWVJmM0ltSzVxYnAwQ0pwQXE1Wmd6bjlwQkFUdThrNmVZR0Yy?=
 =?utf-8?B?c1h1aGFvaHcvbEEyWDJxdkxxcmpjbDBEYXc4dEZSd0RqMVltQzFCVjhlSTk0?=
 =?utf-8?B?Qm1Ndz09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTNCbXZURkpkVXA4NSt6VXZxMUoxb0tUK0tla0tlT05xNU5ucFBoRGZGdHV0?=
 =?utf-8?B?K2VRRTNtMkVjSGp0NGEzREdwcWViaVVYSkRUUDRtYWtralMyNGc4NVdic2Nl?=
 =?utf-8?B?a0ZTNXNlVHJibWJ6TzA4K1dsVHBGRzFJUlBEaGVWWjZvNkZsYnhmakhHdUFn?=
 =?utf-8?B?cGpNNUhOWGRzNFJyOUE2QkhaM0lzbzFud1oxU0FBVjBSMDdtcE5LVHRvY1U5?=
 =?utf-8?B?SVJFakxXR3U0a0NKMldkNGdDNEJNcVpZU1pLYlpySk9wdG1OS3NHdlJObkdp?=
 =?utf-8?B?ZWJQa3MzdFBsVXZNY3NWTVNaemUvZHNtVlhySHg4alZqLzFESXR0d0srRUI1?=
 =?utf-8?B?VmYxTTFuL21iYk5jdkJaeDcreElPd1dkVDdySVFEazhCdXZmc0ZGbXNMTTI4?=
 =?utf-8?B?b0FqaDBSMjRSanNJS3lmMURwZC9mbUFiWXlXVXZ3WEQ5b1hIVVh1ckxtS1JY?=
 =?utf-8?B?RWRzUGVlWkxkQjh1WG5lMDFVWHc0eHIvVXRrZDIyc0FpdTBEU1BnU3RIRjN1?=
 =?utf-8?B?VFJCamw5U3hnSEJITk9McUJmK29uUWIxdTFkVHVqTDFIVXlsZkpDdEt5aFJN?=
 =?utf-8?B?N0JFazllYVFIRXNzay9ZQ2VMSnlJU0JyU3MyMWFHb2ZIcG0rOFo0VlYwTWRx?=
 =?utf-8?B?Unp2RUpFMW56VVhnSEhZK090bVJZN1E4NEIxc2w2N2xseUtjdUVRdHh1UC9P?=
 =?utf-8?B?d2x2cXlRNnkrV1FCNDhWWiszVDhkU2d4YjVuQzN5WHRFa1k4eTNQdUpJSVhV?=
 =?utf-8?B?M2sreHJkaDU1NDFUajV5UjNZNTVxcGx0aWFZSWxMUWx5am9vdHJnM0M1Zmpn?=
 =?utf-8?B?eWNHdk9HSndWa0kyeXFHbHpKSzNTbXF2WEVCMzQwckRjNzdHZER5dHA3aUZB?=
 =?utf-8?B?UUk4SzFqTCtzelVQUW5qVkIyODhDT0JNb0dmckhUVjlwU2NvVm1tSGJNN0Nv?=
 =?utf-8?B?dFk4OEgwc0xvY2xaNklaRXpYR0prK3p5TzREK1E0eFIzcmdsUjk1czRodG1x?=
 =?utf-8?B?amFySXdoYkUvUkFJNTQ1eFB4Z2d4NmFtNzlScjBna3dFdEJyK3VQUFJ2Nk9L?=
 =?utf-8?B?bkx2VHgwRExTeEtMUVBGMFNSUkhkczdDOGtxOEZnaXJRdW1QamU3cDNvOW1m?=
 =?utf-8?B?aHkxTU5NUXlYclp0azNKa3ZDRWd1a3JXQUgrV2VsdXpkVWJTbE43WExYd1JY?=
 =?utf-8?B?d25hZnNqMGYwRmY0Mm85aXJsK0MvK25jN2R6K01vMVg5R1BZb2RSZWZ1enBV?=
 =?utf-8?B?WWlzZmdmQjh1cEg5MlNiVXZHWVVJS0dpOFhxTzdBamJYYlpNaXNYbzVnYmlG?=
 =?utf-8?B?NUc0cUlSU0VDRHREQ0hUT2EvQlVqaU5HM2xGMDhoNm83Sy9IWGNlVnFvTGE5?=
 =?utf-8?B?OGVmOHB1blBpSDR1Uld1aFJhVFQxdVRNVnhCdjd4SUVSRjh4dUEwY0s0ZVlU?=
 =?utf-8?B?WTZiWFVLN2pnUURidFV4N3BsODBhdTFnUVNxa0c5Q2pKRVEwUXBaZXd1WWRW?=
 =?utf-8?B?cDRNK1JqSXM2bkVXdEpOZklwUzd6OUNLOUZyZ1JweW4wYzA2Z1lPRENGY29j?=
 =?utf-8?B?OGVIQkZacUZwS3ZLMzZHdm1sbnVpcGJaSFZwRVRzaEtmZHZpNnNJaFd3M1Ir?=
 =?utf-8?B?bGpTV0kzN0JPOHEySmlxVHBUczZ6Nm9OeHlyc0Mzcks5S0dmUDBSa3pON2h0?=
 =?utf-8?B?dHBZdG1jY25yTS9XQ3VNbWpxRlh3V01VZmJqL0tpMzJ0VCtBRVpnQ2lwSDJx?=
 =?utf-8?B?aGc2dkFWeXJtVm9LL3JGOVhWVmpnSG5KVFAwOEJWcEtBdmx0TXRmTlRKKzBl?=
 =?utf-8?B?bWcrSUd0b1NIakphZm9FU21BQ2J3UGVTRCtiMlcrV3k0RVJSNHdvRVkvME9D?=
 =?utf-8?B?TXZEUWxOUjB0L0ZFTVVvTVFiSmoxR21kenF1ZUxZeWxaU0pwZWRCK2FXYUdM?=
 =?utf-8?Q?7LwhtqyDFD6BPrHsfSY+h1B2Xllo23Yq?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 47f3a661-93bd-42a7-4d6e-08df650917e4
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 17:36:24.3751
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB6967

> When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
> has to share the regular send queues. virtnet_xdp_get_sq() instead
> checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
> case. It then picks sq[curr_queue_pairs + cpu], past the end of the
> array, and does so without the tx lock.
>
> Test xdp_queue_pairs, which says whether dedicated queues exist.

What if RSS is negotiated but MQ is not?

virtnet_set_queues() returns 0 without updating curr_queue_pairs. But virtn=
et_xdp_set() still sets xdp_queue_pairs.=20

So XDP may pick a regular TX queue and skip the lock, race with start_xmit(=
), right ?

In an RSS-only, driver may incorrectly record the number of XDP queues. thi=
s might be a separate, pre-existing bug

> Found by Sashiko. Reproduced in QEMU with 8 queue
> pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
> __free_old_xmit() without this patch. With it, XDP_TX works and KASAN
> is quiet.
>
> Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>
> ---
>  drivers/net/virtio_net.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 2b58b7e4f059..ac87a87574ef 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_in=
fo *vi,
>  	return 0;
>  }
> =20
> -/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for x=
dp tx on
> +/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp=
 tx on
>   * the current cpu, so it does not need to be locked.
>   *
>   * Here we use marco instead of inline functions because we have to deal=
 with
> @@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_in=
fo *vi,
>  	typeof(vi) v =3D (vi);                                            \
>  	unsigned int qp;                                                \
>  									\
> -	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
> +	if (v->xdp_queue_pairs) {                                       \
>  		qp =3D v->curr_queue_pairs - v->xdp_queue_pairs;          \
>  		qp +=3D cpu;                                              \
>  		txq =3D netdev_get_tx_queue(v->dev, qp);                  \
> @@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_in=
fo *vi,
>  	typeof(vi) v =3D (vi);                                            \
>  									\
>  	txq =3D netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
> -	if (v->curr_queue_pairs > nr_cpu_ids)                           \
> +	if (v->xdp_queue_pairs)                                         \
>  		__netif_tx_release(txq);                                \
>  	else                                                            \
>  		__netif_tx_unlock(txq);                                 \
> --=20
> 2.43.0
>
>
