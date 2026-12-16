Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418718;
	b=OdgFK7sZ/Zy/Fh8lj+SSP4hOeDwbbgkrc9HEUlW1ySuhwfkU7sRq/tsrNaMSDpKlR738
	 hV27FroBhB4K/U24uFKtkWqQZuqoYAdxRr08TbQA/uchEZj3x5fY3F0HMmc1ya4F7S1Nl
	 VCgNbO/WLaddvkDfKAs5f3Zuv2akjWgteWksYpQqzVWVsrK5yAJrJn58ekghdJ6YyPtTI
	 SbSStVu26Sh3w8LKpTb74Tu9Pq+W/XjOKWSYk4bizadyApxDARLLL4P5QsyChEDeViBxz
	 gXTgac1ZMCO4h3srI7qOHGUkC7oKAkChsEypYZEfTeWINk3fWJAIhIh4XPG8ItjQ8VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418718;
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
	bh=tnb69aoQobheT231g/Ct4393eXi4Q/AOpkyBsfWAAl4=;
	b=0ZscXQ8ZRUB9ijjcvAYBreEZLeDS3YoumfOEPUpdOBwCNRzLDXFygMxddZd59HPNZ4b/
	 bHM8xTNqqrYOTayPpewmjxt/hiL1co6RKqQhqhthZCAul/aP/wSlLsnno+8NC+xq+9Q/f
	 YeeucSfYgxH04u4XUJhhZLLVwKsttWwXal5re51yUcv8BNBt/oJZPJiciBvl6RQhntHCq
	 ftBZJgrdFwiLnsgYTq4Nm5CnzXPfVNNtD9xIID8g02qNmxAjgvuPG2mHksYpjPYxQMaHw
	 FgQFhVi90GlUITGYy+nhvD/QG2p9fGwbtG07/lAGIXqAWGlYul0MRG8gQ6lUVuMP+rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=s9ln94uc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.19
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010019.outbound.protection.outlook.com [52.103.66.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC43606A322;
	Wed, 16 Dec 2026 10:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC43606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=s9ln94uc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZNTznkMQTPauoNHaQX3FE8i68VoQSIdGSLuShsN3FEtygbIfmajvc3TEZEkYADY1G8wLiJjYx0Ab+/xUh4ZAwXa2hS6smh6UWWvGpwkEXsBI7gRlSP+HoZaiaiMT1ygDV936AJ58JdTdLaICxrqzSUBFEne34DoH0LTeuVl+ylKFw7NzSMtpMFDNLBb1TKdEnxzpO6raBNZpA8OexoqqpYO7516ELxcI94MbUKfrwooRTpsKB/mL0VBz5BTe0mkBTMs9dwug5frlkU+gjng8SLGREm7l0LJkrVb7T1RRqa+2HJBY3NRDB+RC727j/HgCGfx+6iibBTDmFeKf/AOTag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tnb69aoQobheT231g/Ct4393eXi4Q/AOpkyBsfWAAl4=;
 b=HJHTA0kl+ie9LDP+y9Pq6r+8eK2fBtqY24DUHxzIDYz/6qzaAcdIUKvfat14nkz/f89UANEFJGy9KxR56tGRl9gYA6e+ATdasGrxQQ355XnX5TJ16Ma2EuczR66mbxi7UGA5K/pvY8HnmOV6xs9l7Cp/jBvF3bGCYvTSCD9bI47REfswRtPVcW14zk3l2q0mE8XeuF4sqgD9E9qF9EwkdBX9FH4Rfd0uDh/NlcHUkasodQxgeMLfAmBJLcDTX+bhLZsu70YEfvZV1pnQx9nu2klhZDbVVG7N72dLTUj8QD6r6F3UCz8XGrVw/StRHkaoB1UOy31I6O+MVrnrCdMoXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tnb69aoQobheT231g/Ct4393eXi4Q/AOpkyBsfWAAl4=;
 b=s9ln94uc0IfVZTsftdbcqk4xD+JPuuxzP20hFBVQQEnBQLHzuEXbAf558MiK6qJO9imJfWhjCSTGc0ZLqKbjSwfjKXzk3wM8SHGh6enCZgy6Mh/ZhzQ67VsM1aMaieWldmm4GkDTYdhMsKUlND93pcqqRB8eWbYiKMiBVuAgPtw1v4ihBqz/GPVy4hQokcb/12flBGusR4ATxN7ih667g5I27kzN8RzA5I+tWZqbwS0ORZzUCy2pohPWlm3Wbvci2ZouLErihRo8POIgXXgIxUQeO3aHbHdwswe0Va6KBAn6M4eHokgjD1ZWub516WG6th8Oc825BlPDS/d0NvrufQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSCPR01MB13614.jpnprd01.prod.outlook.com (2603:1096:604:37e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 10:58:31 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 10:58:31 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH]_virtiofs:_don't_allocate_with_=5F=5FGF?=
	=?us-ascii?Q?P=5FNOFAIL_when_reclaim_sends_a_FORGET?=
Message-ID:
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <chris@chrisdown.name>
Cc: <miklos@szeredi.hu>, <gmaglione@redhat.com>, 
	<vgoyal@redhat.com>, <stefanha@redhat.com>, 
	<eperezma@redhat.com>, <fuse-devel@lists.linux.dev>, 
	<virtualization@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <liwang@kylinos.cn>, 
	<kernel-team@meta.com>
In-Reply-To: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
Date: Wed, 16 Dec 2026 10:58:26 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SEYPR04CA0029.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::12) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <8380d030-3b8a-4c09-901d-0c088cf3f76f@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSCPR01MB13614:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a5b5fb4-b8a3-459f-08df-08df5b638579
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|22091999003|25031999004|41001999006|5072599009|24121999003|23021999003|6090799003|15080799012|4140399003|24021099003|25010399006|8060799015|16041099003|19110799012|55001999006|440099028|3412199025|12091999003|40105399003|53005399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?bzlRc3BIakRiMitlTXd5d0lxR2FCelFPT2Q2TVJxVldtNmlKRlFRRjdHaStU?=
 =?utf-8?B?TXo4UzBRaHY3ZlBXRmFFVVV5bEJNVXZZNTRmbEh3c3VwZTZKNk1KQXVBMWkx?=
 =?utf-8?B?MjVRaERUMHIxMk00bjZHZFhndFFBS1ZSUGZtSkVBTTQ5Vys3clI3Y3hFbHIr?=
 =?utf-8?B?by9vYkpWYzVBQ1JhdmtNK2xtWVJSSVJyWngwRWVKR2VhQlJaZ3FGbHMrbFUz?=
 =?utf-8?B?blh3YmNmQ0hYd0hmL3F5SkVYNGlydS9jN2tmaDVIQk1xR1dsbGpVL2tSS3Z2?=
 =?utf-8?B?TUxoY1pMV091Rmw4T2kvTDN1VUVqaXh0Z3lBdlNEek1BcEtYL3VXNXJEWW0r?=
 =?utf-8?B?ekNGdjQyNzdrM0VTcm5DUHY2dmpNZnFFTzBpc2lQRS8yR3F5UVdIKzEzSGgz?=
 =?utf-8?B?RVNDTHNlcGtOcngxVHE0R1lnc3BON3FxMU13c2dXT2tOdDVya1ZYbFZVeUVV?=
 =?utf-8?B?RWdHTnZpSHl0LzZUNTFrejM2Y3dESHRUTGwzK3R6SklTdW1PMlEwMmpORTFV?=
 =?utf-8?B?cnB5SG1JQ3NRZU1sQ0dIK0xkTElFL1QyNXJYclEwaUZUSGlIU2RoMTFDZlpZ?=
 =?utf-8?B?d3VScXh1S2pGOHYwczgxZGYzVzVFd0UzZEgyRzB0bnRwTWM5TnNrcU1PL0Vz?=
 =?utf-8?B?TFlhbVdFOCtPSzJhSU9IZGR5aDRRNU1RK2s2aGRBRmlhdHdkdjh1Wk5tR3dz?=
 =?utf-8?B?SlJUNjJoZzF3Y2Q1dHNENDJXTTAvcFhaZk4za2o1R0diVG1CdXFpbk0rbUhq?=
 =?utf-8?B?c1hkYXlUa1hFbkJpSWRmSGYrenZyR3BRckxRNTU5UEJtdGl3TlU2Z3h4WEll?=
 =?utf-8?B?MGdlQVA0RlhROHBpRCtMVmdXVkFNTHRkTXdZdStPMUJNOC9nZXBUVXZ1ZmxV?=
 =?utf-8?B?Vi9TWXFJb0EyR1lqczJLWGVnMi95WlVSamdCb0p2SzRTLyt5emJvM1IwdXQr?=
 =?utf-8?B?aVdKcjFmeXdRVFJpaU5TUGd2OTNLRjJBWnpnaDJDYUpJY1krTURLbFJsbkhB?=
 =?utf-8?B?M29jcFRVYjZvODd1K1RQMHhlUFRXNWpFZG5OaVlEQ2EvY1gxOEczNCtiVTRn?=
 =?utf-8?B?OER5OWsyOVdpcUwwTTRyZFZiOHRReVZzR1NOZlB0OSt2K3RLMnk5eC9OdENt?=
 =?utf-8?B?R2JDeFBhRldSNmJoeHg0UnN6U1lIZ05hVDdTaURZamE4Z3pkTG1nZEZ6K1RY?=
 =?utf-8?B?Vkw0WGZ4Z2NpQk51aW1DV0hZNzJuU0Y5TnNnNEo5aXBBdDQyTWJ5L09weTNm?=
 =?utf-8?B?aGtpWG9CTU5wVzdWcHZCMG8wL1ptMFNMN1d0SFZqVXJLbGFlWndnOHlDbkw3?=
 =?utf-8?B?UFVDOFZxQW9tWnQzaWNqSlcrK0dJanRmckxXUDJUTlJ2QVR4K0FpMVI2ckc1?=
 =?utf-8?B?NDRRQ0JZZ0QxQ1JVVVdtNGl2S00vVXFHclB6SUVvU0ZlcUFRbDB3SWhzZzRK?=
 =?utf-8?B?T2VvVXNUdzh3a2JLUytDbkYzTGxXWUdKcGZFUHpmUVFCS3ViVGg0Ty96R29F?=
 =?utf-8?B?enRRR2w3bmNKV3RzclRoek1KaUQ1Y0JCa2xuZmM5QnQ5cS9JLzRHclNqQm5j?=
 =?utf-8?Q?FcTnkxEa6YwbovQRZmH7SXb2Latwj8BAqOwfsFXhV7y0hN?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WVF0YTdVSlNBdk1aMmdJS2xhMWFqcVV4RG92Rjcwc3Ivelc4cTFwOEZ2MW1G?=
 =?utf-8?B?S2t5K0IxaFFTdmNzYUcxTkVHUi9NbTlSNFRMWG15WEhZUjJRYkhnamtsQmpt?=
 =?utf-8?B?T0dQOTFtZ0ZMTldpbHRFZmlOcVZsWXBoSlJrdFBsMTJUNXlobGNwV0NNRmpn?=
 =?utf-8?B?S2xRTzJJMnJodkJMVU1jZnEreXRRWWFvTWpTckdCMTFyVllYQitNbERrSCtX?=
 =?utf-8?B?Zy9ZekxlajNUS2NtUzIzbFM4dm9HcitORVI4RGtVL3prSUd1QnhsdkdCT0hn?=
 =?utf-8?B?SEhwRWZ4TTU1TkQ4UkQ3SjdBbU9BaFZqRlVjT2tVQU40dEFZUmhOTXFGc2pm?=
 =?utf-8?B?anR5bVdNcEM5bnhrcXd4ZkJ6dThqb2lJcm1LaWVOaFVYVWgzV0tnYThXTFdt?=
 =?utf-8?B?S3RNRlpQT1ZhYk1Bb29WNGFGcU0xWkROVkZFVHd5UzV1T1Ewa1YvSk5YNlVZ?=
 =?utf-8?B?QlJjTFN1SkZEQ0U1Tk90UGF4aUJ0Y2hhQThVSG8yZ0NIOVpXZ2o5aENoS3pw?=
 =?utf-8?B?aHdVTmRhZkhraE9mZlcySkpWaGd1K1hxdXpvaWZKYnVTWkU3ZC9XcTBiNC8x?=
 =?utf-8?B?WXZWdVczRnJKcEYvdGRFbTZKSkNlUU9jamhNZXZyYXFIeVZBVnM0eHQzVlpw?=
 =?utf-8?B?eDE4ejFJRFh2RyszN00va0RGU3BTVzJqM0xsdlBOOVdnc3dPYnNNRkpvcnVt?=
 =?utf-8?B?WlZiZWxiNkpGUFFFR1NxKytBRG9KcFI5MElwM24vd2ZyM1FJMEFEMlROQkUv?=
 =?utf-8?B?WUl2cllQRjNqZVJ0NFFCSEpCSHd2R2RaaEhPd0tGZUc0MDV6RVZJQmwwME9z?=
 =?utf-8?B?cHBxQ0dwRHJNc0thSFlZc0lPMlFhUU42K0p2TkdnSGN3MWtNZldheHRLSmJz?=
 =?utf-8?B?UlNLUlVsNHM2RjFjek9XOHhxVDhwcHNFeU92L2JpdHpNYkNSenhDMWk5ZE93?=
 =?utf-8?B?UXgxR05adjEraXRHSmJKczBaQXJPbWJGL2VEUDNFMHBtRzkvR0xINzJCT2I1?=
 =?utf-8?B?alNjTCs0Sjd1QzgzSFZKem5FRVVmKzQ3T1NvNVRGbE53YTZrOE5Sa0p0eDdB?=
 =?utf-8?B?QzNha05rbTBCSEk0VnJQdmNXdnBBeUVSTVFjSEU5S0ZGbkZlQ0UyYkt6TndR?=
 =?utf-8?B?Q0Fob3J4RStOMExZWmJjMXpENFgxbm9VcGFlME5hWnJhUXdhS0hWUkxxUXcv?=
 =?utf-8?B?OExXbG1RYzZBamhxaE1UK0FiLzhjdHc5MUx5RHZlaUk0RWVWNGFPSWRuN29y?=
 =?utf-8?B?ZzJ4UXVPcDQvWk0yUklITlo2MXQzQ3BTMkxINjdVM0NQdGdSRWY5Yk80WDY2?=
 =?utf-8?B?OHVqRzFDaXRqekZ2VURWUHptTitmOUxyZnZ3Sys1eDlIUURnenJqMFpaZjNX?=
 =?utf-8?B?WUUzenNQK2c5dVdrNVg4aG1RdVd5R2pNVHZOaXN0WG14NlFHMHBLN0pnVmFx?=
 =?utf-8?B?V2crQ1F6YW8wS2N6cHZoMlgwTFhlTndpVStqdUIyWVpvQk4vWEVTbm9zU0xJ?=
 =?utf-8?B?NWZxNVB1bkVrV1lCT05LbUFzL2pVNXlpbnZ5U3ZyTnkrVnRLaEszNEM0OWdl?=
 =?utf-8?B?SWs5OXc5cUozaktoUHRiT1g2cVFYU25iZ0UyQzQ3K2kwSHIrZGc1TDA1N2pS?=
 =?utf-8?B?bUg1QkpaNEM0b1JUb3dGaXROYkQydmwzMzR5MEtqY1Yrb2gxeklDTUlRdXNt?=
 =?utf-8?B?UGlGTTZNM3p3Vjh3K3p4Q0wxNEttVys0bHJhSGRiNENxYm5aVk9IMHVCVlBk?=
 =?utf-8?B?d0s3NkNvclZWbXVWd1NlOEk4eVk4NWhMM1gzM0JZemFWN2JZNWxod3U1b3Ey?=
 =?utf-8?B?VHNYU0Q0aUdmczg2Q0dLSXJVU2ttRUs5dWdlNG4xLzY2NFErbVRmeUNnYmx3?=
 =?utf-8?Q?zy7P56vBPxbTv?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a5b5fb4-b8a3-459f-08df-08df5b638579
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:58:31.2292
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB13614

> While running memory pressure tests in VMs with a virtiofs root for
> another series, I saw this warning from both kswapd and direct reclaim:
>
>     WARNING: mm/page_alloc.c:4837 at __alloc_frozen_pages_noprof+0x1766/0=
x1900, CPU#1: sh/3712
>     Call Trace:
>      new_slab+0x1e7/0x2d0
>      refill_objects+0xdf/0x2f0
>      __pcs_replace_empty_main+0x215/0x430
>      __kmalloc_cache_noprof+0x330/0x380
>      virtio_fs_send_forget+0x39/0x90
>      evict+0x133/0x2e0
>      dentry_kill+0x99/0x330
>      shrink_dentry_list+0x87/0xf0
>      prune_dcache_sb+0x59/0x80
>      super_cache_scan+0x17b/0x200
>      shrink_slab+0x209/0x4a0
>      shrink_node+0x29a/0x6b0
>      do_try_to_free_pages+0xc0/0x3f0
>      try_to_free_pages+0xe5/0x200
>
> I reproduced this in a guest by looking up about 200k files on the
> virtiofs root, then growing a SCHED_FIFO task's anonymous memory with a
> SCHED_FIFO spinner on another CPU, so that the hiprio completion work
> runs late and FORGETs pile up.
>
> The reason is that virtio_fs_send_forget() allocates the FORGET request
> with GFP_NOFS | __GFP_NOFAIL, and the dcache shrinker gets there through
> fuse_evict_inode(). Reclaim runs with PF_MEMALLOC, so once the reserves
> are empty that allocation can't reclaim anything itself and can only
> loop until someone else frees memory.
>
> Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
> the link to the hiprio dispatch worker.
So if there is a worker, why not defer all FORGET requests to the worker in=
stead of maintaining two paths?
> Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  fs/fuse/virtio_fs.c | 66 ++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 51 insertions(+), 15 deletions(-)
>
> diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
> index 6ddb2f181a16..f6d5d6914224 100644
> --- a/fs/fuse/virtio_fs.c
> +++ b/fs/fuse/virtio_fs.c
> @@ -52,6 +52,7 @@ struct virtio_fs_vq {
>  	struct work_struct done_work;
>  	struct list_head queued_reqs;
>  	struct list_head end_reqs;	/* End these requests */
> +	struct fuse_forget_link *deferred_forgets; /* Left to dispatch_work */
>  	struct work_struct dispatch_work;
>  	struct fuse_dev *fud;
>  	bool connected;
> @@ -609,6 +610,22 @@ static void virtio_fs_request_dispatch_work(struct w=
ork_struct *work)
>  	}
>  }
>=20
> +static void virtio_fs_init_forget(struct virtio_fs_forget *forget,
> +				  struct fuse_forget_link *link, u64 unique)
> +{
> +	struct virtio_fs_forget_req *req =3D &forget->req;
> +
> +	req->ih =3D (struct fuse_in_header){
> +		.opcode =3D FUSE_FORGET,
> +		.nodeid =3D link->forget_one.nodeid,
> +		.unique =3D unique,
> +		.len =3D sizeof(*req),
> +	};
> +	req->arg =3D (struct fuse_forget_in){
> +		.nlookup =3D link->forget_one.nlookup,
> +	};
> +}
> +
>  /*
>   * Returns 1 if queue is full and sender should wait a bit before sendin=
g
>   * next request, 0 otherwise.
> @@ -673,9 +690,27 @@ out:
>  static void virtio_fs_hiprio_dispatch_work(struct work_struct *work)
>  {
>  	struct virtio_fs_forget *forget;
> +	struct fuse_forget_link *link, *next;
>  	struct virtio_fs_vq *fsvq =3D container_of(work, struct virtio_fs_vq,
>  						 dispatch_work);
>  	pr_debug("virtio-fs: worker %s called.\n", __func__);
> +
> +	spin_lock(&fsvq->lock);
> +	link =3D fsvq->deferred_forgets;
> +	fsvq->deferred_forgets =3D NULL;
> +	spin_unlock(&fsvq->lock);
> +
> +	for (; link; link =3D next) {
> +		next =3D link->next;
> +		forget =3D kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
> +		virtio_fs_init_forget(forget, link,
> +				      fuse_get_unique(&fsvq->fud->chan->iq));
> +		kfree(link);
> +		spin_lock(&fsvq->lock);
> +		list_add_tail(&forget->list, &fsvq->queued_reqs);
> +		spin_unlock(&fsvq->lock);
> +	}
> +
>  	while (1) {
>  		spin_lock(&fsvq->lock);
>  		forget =3D list_first_entry_or_null(&fsvq->queued_reqs,
> @@ -1299,25 +1334,26 @@ static struct virtio_driver virtio_fs_driver =3D =
{
>  static void virtio_fs_send_forget(struct fuse_iqueue *fiq, struct fuse_f=
orget_link *link)
>  {
>  	struct virtio_fs_forget *forget;
> -	struct virtio_fs_forget_req *req;
>  	struct virtio_fs *fs =3D fiq->priv;
>  	struct virtio_fs_vq *fsvq =3D &fs->vqs[VQ_HIPRIO];
> -	u64 unique =3D fuse_get_unique(fiq);
> -
> -	/* Allocate a buffer for the request */
> -	forget =3D kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
> -	req =3D &forget->req;
>=20
> -	req->ih =3D (struct fuse_in_header){
> -		.opcode =3D FUSE_FORGET,
> -		.nodeid =3D link->forget_one.nodeid,
> -		.unique =3D unique,
> -		.len =3D sizeof(*req),
> -	};
> -	req->arg =3D (struct fuse_forget_in){
> -		.nlookup =3D link->forget_one.nlookup,
> -	};
> +	forget =3D kmalloc_obj(*forget, GFP_NOFS | __GFP_NOWARN);
> +	if (!forget) {
> +		spin_lock(&fsvq->lock);
> +		if (!fsvq->connected) {
> +			spin_unlock(&fsvq->lock);
> +			kfree(link);
> +			return;
> +		}
> +		link->next =3D fsvq->deferred_forgets;
> +		fsvq->deferred_forgets =3D link;
> +		inc_in_flight_req(fsvq);
> +		schedule_work(&fsvq->dispatch_work);
> +		spin_unlock(&fsvq->lock);
> +		return;
> +	}
>=20
> +	virtio_fs_init_forget(forget, link, fuse_get_unique(fiq));
>  	send_forget_request(fsvq, forget, false);
>  	kfree(link);
>  }
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> --
> 2.56.1
>
>
