Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824188;
	b=3U9ok5QBiClbUHmDozTV0ss6WKs3Q6lkJzfxIMJ+Ah/7CVp+3xqV1VOy2Evu3TMQY5z9
	 mpIUFVgF4J9a55lKjdVwWCzadxu5Z2e2WtiS6DxArlx/g+N+7wHGvzed9HUEUwp3V33Jx
	 zMevW2Lpai+EMNLZk/pnAt8qTLWbnmiOUbqU25LojR/sk6z+8jaR4H4Gu+BcUHT95JTc9
	 CXER2srfk8t0hwVGE5v3naAUOS3dcbdkcwTu4a0cm++jdMLD1FS+/6FbCbFMoHAheT3yu
	 PL1hNvvXT7O8mVbqhhvf49Y4uHO0tZHr3elcqigDfH8c0qe8IiGNfdPEYPE0iPvUKKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824188;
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
	bh=M1/mHyE3vEgrBHmMaL9R5mdOdcrRr2fbp/11+bhUi0M=;
	b=o1N5lwBu1rlSrzMn2D2jh1BzGQ3m9YBHwxafks9OOrgkpLeJbUFdh4CpFEqbiR0SXZjf
	 ZepTw0tARYhAfWwi+XvqE8mZLPPPZgjz9FQxJsQvuw+OcjSknB3LmAjYgjyQoVjekOAcC
	 T2/u3jVp3zQt8kMUTzEcOV18DWrpT42pVeaKHU4JRo0M/ef8zx8ZPH5sVFdHVa0RtPoZb
	 0gnyYWceglyBrK8zT0/BlPf2P/QG78d1Ke5+/HPZ56GOnKTF6WIrBk4a4vCNMCU/E2lV6
	 odrxroheUK8rUntwL6Wh2vqgvM/xfRH2x/FcabCmUIeSxXaS6P6Rj5GBh/grFaLba5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fHrLHvXF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.21
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010021.outbound.protection.outlook.com [52.103.66.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB70A606A338
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 13:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB70A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fHrLHvXF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WjQQb1qzg24pxe0KcT8P9QpFN4B6nTxGPXD7+Y01jcjfFzVp0TKhBE2CsyjMNy5rKk0o53BJq66ka8Hka2PZsZaQLiw42wxxldPsWckkPuNFAW6TPJ/HyTXwUvHiPar6uzUVwCLZ5BHSWzlpilAM/5W66QFalogcYPxhU+APPAHptVYCEGpJwVbhTMhOvGlXAIAco6TXAkN2dwCwCAkHrCxpe0wGb2ubzsAOSV6uXjqYEAXt/ikEksT4Rx+FUmvzQLJQrSCNtH50LhwR9C7M4kXC1p97I3wv1k/pnXqCtzJWA6GcW1PJ2l0cUCm756ILvSxXAt9WMUGAgmwoNz3kfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M1/mHyE3vEgrBHmMaL9R5mdOdcrRr2fbp/11+bhUi0M=;
 b=vA54rIVaDd3zXF2d7rgBD8X58S40+5dSUszZeqYlnkc5yS0RDxyJ4F8lfD2cQ9T4hTRnXERygGv/wObOhRsW5eLu4um+ACa67WuxlimP4Ck7Dg16XhAuWq9IBB8lbHUEaaJCrZQcaBgVTti+/7jCJy++7Es1PwgvNS0BdKcTL7PEJZRWmZuwk4+yjLP10Rjw7CIfZfRaMXssSlAr+NXGiMGnAmE5qc6m8veO5xpi5+FZ2W3+w691nc2S/HnAs6BmGKj4/ujqgqDP41RB5Jqo/aytzry5h2+OyPLQNYXIV8glY+eSubXNx6ujBD59BkWjjCsAuIYSrbhWQEH2HCHOAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M1/mHyE3vEgrBHmMaL9R5mdOdcrRr2fbp/11+bhUi0M=;
 b=fHrLHvXFNzt/vUUhb2t5uIhnjFWH/SrMK+cnqGOsx1s0Dw3jzXrHpcdd85+r8FpM7Hzsqvki3bGEoaWmRm5YchbsnMPo0kVfrc3IlOxR5UgXPHSGtPW312AR7eIATzEBW6XDs5Sh6H33oZp/q5097vqFaSgV011U3izXLTQpUBe11A8GGDrtwH05IdZE6suir6p8TuZzrIA4Mey0OXBYoikgNAx4Q6ZixNSAqCFL/AEnDR0rktaN1ANWmCR90zWPC/6mLGnksHCa8/PjOubuokAxiYHiLHUnj1yPATvnEW3JAZ91RQUOue8Qo+xfVqgpAd2oh2bJWfhRl/Ozsm9yww==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS3PR01MB6564.jpnprd01.prod.outlook.com (2603:1096:604:10a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:49:42 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 13:49:42 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH]_virtio=5Fconsole:_don't_leave_dangling?=
	=?us-ascii?Q?_virtqueues_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB1025173AE78CDCB6C7018A53CE7552@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Mingbing Zhai" <zhaimingbing@cmss.chinamobile.com>
Cc: "Amit Shah" <amit@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, 
	"Arnd Bergmann" <arnd@arndb.de>, 
	"Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, 
	<virtualization@lists.linux.dev>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
References: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
Date: Wed, 9 Dec 2026 13:49:36 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0023.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::19) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <c7de6b39-00e3-4a82-aa6f-835f1129d1d3@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS3PR01MB6564:EE_
X-MS-Office365-Filtering-Correlation-Id: 90035a50-c0ff-471f-1e94-08df55fb4676
X-MS-Exchange-SLBlob-MailProps:
	EgT5Wr3QDKyfJ5ctroE+AnoJKQNH7uyZ0o1VJJA4w5u54EmQWrEPaY1AWk6kP346aEJY9FMOSnaa+atL82ngQNMja6billAqicsHuTCjGbPXrBqK/EKWocLv8Nw9qHSXxqlJakwaMHC8ADvuxxhdOLMojQtF/zPqvm6uZ5MNE4bcHdbiTC9vKmpb5YwKdh+mDlp4mMuBlWnzIjv7holl05PqJmv6QUAIaLWXooWY+cpoqZez9oZ8lBs5Rv8wXSG2mCXCKd9E41sw8HLrIohoRfEKzkHerjavG3YvEM5UQuT5vUsZWZAeU1kQW/YqF8GiFh22LmmEqs9gr9jPPJoTduuxefrecxt1TOJAPA2USKDC0H5FkgFGuDGhG9dVCTMPegAaaP+ZpKnPdLJf/M3xBp+OtPD0IF3LGDvXYz2PyNvnktiO5SC9JrgNorL0Hr2VNRqhv+ATFUf/Xm5u6PtZI0IhQkLjnr/hTy0Mv00l/efrj9E0tgFBvBmoAloidmFg8YsOyDO9WJ0EAObJgBddlx+YebS6ie8GQ3lx+sYJVm6l8fqj2tBzvASDtVkDRuLFMItDDKDyoOWXfo3jtMyJP15XSXmjISy0ZtkozLF1XpIpyBDcDEvy+uZfQ6rTzYUDlQElBxgupxmXBSZS/df69CVTrZmp66RhRu22CcMqlGjM8MG3ksyiXZqyLVR8r6el/+Swr21Z1ArMGRe6JeT/ZoDLZsMTXP8/5vwf10djJS0=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|5072599009|6090799003|24021099003|25031999004|22091999003|24121999003|23021999003|15080799012|55001999006|19110799012|8060799015|4140399003|25010399006|4302099013|3412199025|440099028|10035399007|1602099012|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?cHZDTHZwU25INGZyRmkzcWZOMXpLZVU4UEc3bjhBRkw4YkVoQUdBQnRsenYv?=
 =?utf-8?B?V0lyWlJVLzNCQVptdDd0bTlTZnNramI1azAyaGVTRnNBYmRCMGw1dGNZWUZk?=
 =?utf-8?B?R0l5UTVacGkvWW9hSW1JbzhOVHdQejNMekE0MldOUTFaei85eUU1QVBEK1F0?=
 =?utf-8?B?MWJxdUF0RXoyVkY1VkNodjM4RngrTGJBTDFjRnc5ZnpjZjlwb3FwdnpRSTRn?=
 =?utf-8?B?VXFOOWh0dkJVK2dQMEUyMWwrN2MvdTFLKzdkUVdTOENPNEczRDExWG5HS25r?=
 =?utf-8?B?YUdNWWJSU2QrSGlMR1FQYXVaaitwdms4NUhkWE9sb0lrTjRXazJQYkdMcmcy?=
 =?utf-8?B?MjVOcmRuQUlTaFBDM0FtSVE0dDdtbCtNa3FCNXlFYTNsMDBOMkJ5dFE3WmZS?=
 =?utf-8?B?Y2NsTGRNWlRWc2sxa3FqdzZXb0NJKzVaZWdwUmVSL1BGTEpvSGlWN3l0ZzQx?=
 =?utf-8?B?N3RrQnBiZUs1djJhQzJESVg2S0g4V1pEc0d3VWJoRWFjeElHQjdKM3pLOUxY?=
 =?utf-8?B?b3dzeVZPRVFtLytvVG9EVklnRy9jMmFpUWJ0ZjBiNlV0MTRsR2xjanEzWGN6?=
 =?utf-8?B?U0pmM3V6a3JoZUQ1eTRQTlZFeDFXVkFtZExoT0VGY3UxYW1HenE2T1M4aGdw?=
 =?utf-8?B?V0pTTG5LS1BkOWlnN3QvdmIrMk5MMEJwK3B1SlhNajVlaWhnSnpLdFZaWmND?=
 =?utf-8?B?Q1RtYUdCdTRPbnkyYktUL1orLzhjbHlNd0o0YTljOTlWR1pPM1BNV2dxNk4z?=
 =?utf-8?B?NUNiTUpUb1hTUEVnZ1Bpb0FOTG1MdTdQY0g4MmdGK0g1Tlp5MjdVcTZxcXFR?=
 =?utf-8?B?V0VaclpBZ09GM1pwSTRKSlFJQlhJM0pNZy9vTTB0a2EzYzFVUFhPNkZKT3lQ?=
 =?utf-8?B?VGs3WFJsK25PZUFybXlpZ3ozaFVjd1Z1QUNQeXpSQ1JIajVLSWJDeFRyYTJX?=
 =?utf-8?B?M2hENFlvN3M2SUNyT0diM1pvWTUrc0VwbGpDT3haMjVzekgxdUV6ak5SaEw0?=
 =?utf-8?B?KzJIaDNZbEZxdHYvVXR2SVY4RjVIUWVsMEtFY2g3T25WRDN3SWpZcDI4dTdk?=
 =?utf-8?B?Q1FnRk1ac0lXWXg2RUhOUWhlbjcrVlM5Mk15SXlzbzB2YU54N2s3NTVuYy95?=
 =?utf-8?B?Z1VsdkVGUEFnQW51UEc2ZVd1TzV3V0ROZ3dzTGJmNFhrak1UYUdobkVzTEhM?=
 =?utf-8?B?Zjlqa1NFMkxja04zZ0VOUUhDSEt5S2tURmkzVHMvcDJ2V0kvZElMekFyWlFU?=
 =?utf-8?B?RHVKOXN1elRQTEh3TDMxMVljZjgvRytNRmJVTmt1ek5hMTFyR0dST0x1eXY5?=
 =?utf-8?B?ZTlJYnVUUkZ0TzVFc1NZeDJOVWI0WTJPaC9mOXJZeWhNWG5wQk1vaGxVT3Mv?=
 =?utf-8?B?UGUwM1I0QzF2WjdRSVlXQVh1UHp1MEwrTisrcE5kb1lqeUpvUm9hQWFxUG5O?=
 =?utf-8?B?N0YwSndQME05eFRSSFZCWEliWUt0TE1VWVVxcGRSYnVOaWpqZXk0ZjJ5VkpY?=
 =?utf-8?Q?oOwHPjCjkCNPAOwnrxH5o3oueXQ?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFdsTzB6cmVxR1ZleVNzUk9IY0xTNUhVUkp0dkRLWm56NFZtUklBR3JUN2cv?=
 =?utf-8?B?Vm93OXRPWnhKelVYOEtOWkxVSE9KTEJOWGNNcFdJQ0hZbkdqM3lNa3g2Zmt4?=
 =?utf-8?B?dUh3SzFnZjNkUWh5T2ZWaXREQWl4T3RsTmh2QzIwWmVsMC9oT0lEL0kzaTRI?=
 =?utf-8?B?MXZEdXdEZ241cDVlZTVNVndSVzJxSVZuTGEwS3ZySFZ5N2NaQy9MdFNtOGRQ?=
 =?utf-8?B?a1FXbFNwSzNTdGVtdlRSNU1SM2hRbThvblVIWGlFRytSampiOURZOHJaYkZO?=
 =?utf-8?B?dytjby8zdlVQd2VnZ05aSS9Ic1R0cFpObWlOOGN6UGhqL3BPVGdVUTBpRFlm?=
 =?utf-8?B?dnNVZGlDTXRlUFVTVXE0QzRGTUhrYVp3WkNHUm1FUTI1MCtsMGgxTkZSK3da?=
 =?utf-8?B?aUtwZ2t1eGVnM3U4Vm8zeVZGVUFheHBIU2tWakNQT0RDZjlPRHg1eWdZcVNB?=
 =?utf-8?B?UnRieGV3YmNaR1ZhRktiUWNIam5xTUlDSUN2TU43YTVqK1U2QlBNaXFjNlRD?=
 =?utf-8?B?SlYwL2RYdzBKQlBoUTlvaDNyQndDTlRrdDhwQ1R4N2h5RVVIbW4yWXVkN0s3?=
 =?utf-8?B?MUVPUGo0d0M1ZExlOUJZUlEzM3VlK3k0UDhQMUQ0R2tWWWttYno0aGZWcTFP?=
 =?utf-8?B?b1lYaGd3bllWeG9ERnYwVmxMR09qMXl1ekZZNkZTdWp5a1V2U3NsUDJBWlZa?=
 =?utf-8?B?VDRHZUVZbjUyUjk2Rk5SemxwVGtsT1N1RStLUzJyRVpYa3p3YjM2WlQrcGJR?=
 =?utf-8?B?TDQzWm9uNHJ3SWpLZTdwM0FXOHc3VTJyME1UNFBHVG9IdUpNb1NPTGdLcnJn?=
 =?utf-8?B?QXd6V28rMnpUN0pNZTFlMTFBdUVCai9GdFlFODFzNnFQTHQrN3pOQVJaWDRh?=
 =?utf-8?B?QkpHQm9BeTlkYlhUMnhIakRMUTFJVXcyd2tFejJsSkVXeHBtbWRQYkp1K3lB?=
 =?utf-8?B?YXErSXhObVhCamZ3ME5lN2N6U1haM01vNGtxTnhucDFJajRQQ3RjUWNMbTIv?=
 =?utf-8?B?VS80dWZhWnA2WGl1NmdKU0VQNXA4RHY4QzI5Nk43Q295SUVneUtUR2RJTnl5?=
 =?utf-8?B?Si9iUThXdlUvZ21QVVpRWFBmbWljRUtwdDVXMU8xbEMzUndPa2NaL2k1T21Q?=
 =?utf-8?B?M0Jweng2VkE3NytjeGVhY2MwbmFadlJ2R1ZJdit6ZEJPbWRST0NZYUJHTWRz?=
 =?utf-8?B?b3A0Nmd5K3Z2YTVrMXJxWG9kM0Jud3hGTGZrQndNU1ZGclVlQ25BSFN5RHo0?=
 =?utf-8?B?ZldHR0d4V2pxRllRUE82LzI3R0cvanZJY3dSMEdrU2IydlhaYXVCMS9HVS9O?=
 =?utf-8?B?QjRMaU5IcFkxd0RmVzF1MDFCS1oxdjIxdjM1ZHBhZGJlVHdsclU0V2xEMnBX?=
 =?utf-8?B?aXBRN1AxMnpHV1FidzIzbUVKYXlaMUdEUndUZS9FWFJHN3dkV2hiWVoyUFlm?=
 =?utf-8?B?QVRNVStkd21aUjU1N0xwTEJvems2R3JNN1RHV3pSa1VyNm81MEtBbnBHU0xh?=
 =?utf-8?B?RE1UYmFUTVpieDFSM1Y3NmZtT3hCZjQ5N0ZqdmRTY1NWS3NPOGx0aDJLeWcw?=
 =?utf-8?B?M09JZGZ2d1VSeGhEV1lmaXBmY0VQSnJPWmYyU0RMR3ZvY09FSDVwenRNcnFk?=
 =?utf-8?B?L3QyREpKYjNKZGNxWkJaSURra2kyVzQ5U1JRQzNKVWRnbHB6QVZWTXl2djhU?=
 =?utf-8?B?S0gvOGNTZ2tzWFFKdU42dWwwWGRmTkY1dDZNV205S011Tko1N0E4cERkK2hN?=
 =?utf-8?B?TEIvNjJQVFVGSXN1REpiMFRqQVV2TkpJK1pQNUJBUkcrTnJEYXI3bXdTQnBF?=
 =?utf-8?B?QmhmNStFL21vZ3hNaXBtc3dNRm84VnNBN0FaRWhCMVcwaFlNMU9Fd1REcmdI?=
 =?utf-8?Q?NcRhlGK0MZKcS?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 90035a50-c0ff-471f-1e94-08df55fb4676
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:49:42.1837
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB6564

This looks related to Jia Jia's earlier patch:

https://lore.kernel.org/all/20260416233753.134082-1-physicalmtea@gmail.com/

