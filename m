Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798351967;
	b=Ns3C4cyes5dqlRYUFCY8N9WT8mAFiw1Nk9+egIbdsSDLcC67+SNKKnaz1f3heli1pHVQ
	 SOKS5jWdAQB8AlLSQ6VnViKSq1pW8IdCWNzjUIzUofgAP/T6MyWJyPyvm8r/vsa8cv7BK
	 0yexRSmOgRBR64oRivnRxSjK8PaoXmc9VIDmBeu9loaRQwqrec3CH4PlnbWf8RSXozZJN
	 OFEXBqqqIkkTQ/xcrMzxLsoBfYTXPxOLDNKVTO+oqPUPbz6+Vjb9kl34nY7ApoghP9c2k
	 2q0T/Ar2CmVCM+H5rwyMimVqD+4oW8VsYMxKkq2s3vdzNS4TOQ32Y9RLqDbxPuRC1Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351967;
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
	bh=sNV3LBQ9afklc7xEcc2jEcp00FcTOGtPq4bsZN14l+Y=;
	b=uJpbNlU5oj9rmpKbel9BXvUjcqtAi230iY8XrngIHzto4dt4JXRiGc/q5XZKukk1pwha
	 Vqe+cQx7bvXIYnpDGH1nVu+EmX7PcB67j5k1xf4J706j5T/X+We1b98mZe1nJXEwCOxdJ
	 WLEwmuZtaPirHs73gvmIEiFy+DpMAp3RdNcGbhgm9z7eeEz9ySKx44Mu2eXr+5IhX0Pan
	 hbY3w5TQZpeNX84117BH2U5LVhyMXFkDVnq1pK+HTzf48mdclZmkqM5LKgqTCNblvcuYM
	 1P5K5RFgQsW8GZ6nKwDWO6XkL+dla9IM4YqZj9Fbf9qp9mJm4zqe2nOHjqEAfyaM3mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fJ0bxCDj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.30
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011030.outbound.protection.outlook.com [52.103.43.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78585606A32E
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 06:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78585606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fJ0bxCDj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ND8wk7mGU12THQU6uvPxqXnFxwUP+q7jnP7m0azFdC3TbLhct/YVybymmGCqUXjX+MIkMxEG8+FBkJYs8rUHO1dVznq8hKKn2SpHpaPyrbxaqotu4OkLmcSsPrNV/U6wsE1rs7xWtBJiZGvpg6dJ8UCeM/4qpDieHncWQQM1DBQ8SjryEQVS1vfFazPyB1i9R7Q+NBgoX/reL4ql/LrOnM+Qa8Mia4XcpS5TAZLXHa3BYjw7NC8cRsPwef/aqR2KCBvw9rdlkR73ZPE1ZMFxI0XxDcWFjPV3GEDHlUaqcHVI7S7wScr0fyAdL5Qn7YWoniprW/wroR91LkbFujQnGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sNV3LBQ9afklc7xEcc2jEcp00FcTOGtPq4bsZN14l+Y=;
 b=JmgS19JIGQeeHRyTBy/uauVex2l+vZwNeOb+7rAfKrjELtjq15qzZnx1L+ZjVXIgOmzwXnSSu5zLN5/9g7FWFKIVvKV+LRzBKduFo1Pq/hMmZyDhpg7j3JlvtFhZm5Kc1zGqTwhL1w8FQnh5coruH2cYRypTI4vc+NzUHP/8up3G2FuoEHdp6WphU6nndYu9JmweeyI4GUA8qpI8QvMMSr7nRXunhzx1WKKSGR2ENg0RqvjYh9AzZsVsHqm+bs7Z13wOm9Xc8aoPZ+1JhMYRMBuRIJW+1A052ba/NyBJCjXa3zqhv2LSqVDHrhV4394OxTnePOUgCxvs/lWOkWmCcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sNV3LBQ9afklc7xEcc2jEcp00FcTOGtPq4bsZN14l+Y=;
 b=fJ0bxCDjZcp21tMxoPv2dyz3b1GdH9c+UEw2gQzo0D2NVj1rMBRddoFHRqtcitBnmvn7dOlJf2Gq3eyVvTsGkMyazJjbuN6rVVkH1+OrPU/66Tl0BxtyEn3B0TRGgwnwQY1HH0DwH9GO8mNah7hs2YyGLiU3qLRlBzBN4HVjVwQC/dGtUCJPdiLWq2iiwr/9PAIR3MCYc7ZCMWLA2ubJ3AiNzZLkHTXp5AVN9xcCe5UldSJxIMpJ5qAJeZdDgbZ7Lgc+wYQ5UpYy2bn1/rW8IEaRU7iquMrkhQTUItA/Gts7RZi4hICxVWcLDLdD7gnhScNR4FO++PKLPyUa1ZOIfQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY4PR01MB15835.jpnprd01.prod.outlook.com (2603:1096:405:2af::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 06:12:41 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 06:12:41 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?[PATCH_net_v3]_virtio=5Fnet:_fix_teardown_and_queu?=
	=?us-ascii?Q?e_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>
Cc: "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>
Date: Sun, 27 Dec 2026 06:12:37 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0029.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:a::6)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <dc65c9b3-ebef-490e-8ea0-807e45fea395@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY4PR01MB15835:EE_
X-MS-Office365-Filtering-Correlation-Id: 18e142c6-cb2d-45f8-123f-08df63e069c8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|5062599005|12121999013|22091999003|261223233016899003|41001999006|8060799015|5072599009|51005399006|19110799012|23021999003|55001999006|24021099003|15080799012|24121999003|25031999004|25010399006|56899033|10035399007|3412199025|440099028|4302099013|1602099012|12091999003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?dVFHVVZ6NG9hNHNCNC8yRWJrNmhQSFJlYnM0N3JGa1d3YUo0bFZDaVhneHlp?=
 =?utf-8?B?THlNTTN3TlJLNkt3T2lwc1ZHYUdpUHdNa1JyRVc4QnFQdU9hdnJRSzUyb2g0?=
 =?utf-8?B?OTRLQ3orOTZ4NUpNbm5Da1pVcXJSU0hYa1dac0txZ21naHN6K2tkdFNXajB0?=
 =?utf-8?B?MEVkSHJmZlVKSXllRFlaaVFMR3B5VSsycFROWFRiOW1qZEVEMGJhcis2bnYr?=
 =?utf-8?B?RTJUS2Z2WWdibjZ0WUJiY3ZvUG5KWXRrdDlubDh6eXRWbm92T2ZncG5MV0hh?=
 =?utf-8?B?RGlyWGRRSVpQZktjVWlENm9QRUFMRnpadHN6VTltR3VkWXBkOEZ6Uko0SVpB?=
 =?utf-8?B?MVlKRDBLZkV4SDBiSmpmcWlOY253RUQvd3ZJS2x5dlNYeTFzdlE3eGh5dGV4?=
 =?utf-8?B?alZSVFBJL01QdFJHN2Zzd2FOMysva05JbUNaM3VZUEtEUDRQazFmSjhuQW9U?=
 =?utf-8?B?ZStQdmlIeTQ5SWNSemM4MnFwckZBNytMVyszTHBIcnkveEM4SVBIOHhndFpo?=
 =?utf-8?B?Z29FbE9RZ0ZnU2tEWlFFVGZTT2cwS3pTS1AvUE1rSVEwQjI0OUVselJoTTFM?=
 =?utf-8?B?U1V5c0R6MzJnTlpsblRMbk9TNk55OUw1RW00UDlKZHhWWlJWNjlFWXlRRTVh?=
 =?utf-8?B?SFVaOEFTOWRHNzc3ZUw2aVVFRTZ5d0hxVnpoUjRHeG85QWxVb2syVmxUOWtr?=
 =?utf-8?B?Wld5RDR3akJZdU9PZjcrTlRVZFhldy95K2tmODFRR21hWHo2c3kvMDFlZXZy?=
 =?utf-8?B?dDdWTUdwZlVPTnFoNU96bmhVaEEzM0hJVzE2MnlBV2loSElycFNTRWp2REl4?=
 =?utf-8?B?b1hCa2RvamZNUXhFYVVUZ1QvZEViTGhYSWdlVHpXT0xYRUd1YmZpbmt4dSt6?=
 =?utf-8?B?S3lSdTFRYW1yUkJudm5HV0c5dlhPZWZCSGhHeDR6cmQvWXBiRDk3ang4am9M?=
 =?utf-8?B?dXBleXZtdy81Y01QWTA1elVWRXJpMDc4ano4eUhkQXhmK0xjdHQ3UFJ4eG1Q?=
 =?utf-8?B?MGcvd2lhWTFKRjdsZ0Y0ekhuWG9ScmFpZHUwWktyclJFZlI4TmJYbDFBd2ZT?=
 =?utf-8?B?REZRYXhtd2sxd0xpY0I3ZEpSSURZSUVxd3J6TzNGMDlKR0R5TERaK2hNN25S?=
 =?utf-8?B?QTN6a1gxaVBWVVBqN05DWkxlY2psdTFJVjUrZG9sS3JmUDAvVTJPT3hZaGZL?=
 =?utf-8?B?Q0FzMG5oOE5VbGFBaGF3NTJVZDFPbEpLQklCK0piSzJxbWMzam1sNkpPNnJM?=
 =?utf-8?B?STJLaGt0aVEzR0s5RW5jenhSQTh5SmV6RnUyTW5SV1JQWFBKUng0UTcrRWlo?=
 =?utf-8?B?ZVdmNUs1c3hTSVpoa2d0VEI3UklHaHNUK2cyRlZFVTcvUkROSmtqYlRHK0tX?=
 =?utf-8?B?bXcwL3VrUGx4bkhNcEhKcHZTZ2QwVTVWTGM3MjNCMk1sWFh4MTZMbkZaYnNI?=
 =?utf-8?B?YWMrS2dTTVdtZWUxR2JRaEFENCsvZE1hSEVBVmxGS1dTc2NJSytJOVlqdzdH?=
 =?utf-8?B?N3hrOEFzYnFldGhxSFowSDFCcXlnOE5tYVRpQ3ZzdUVHV051eFNPRUoxWGJ1?=
 =?utf-8?B?WTBVOTVSOWl1TzJXcHZOaCtDMm1Ca0RGaTZTVWlHWlU5MFBXajdWWjN6cEpR?=
 =?utf-8?B?Ukt4cGdxSUFweXRubTBlNGRvUUpqbGltWTJuZ3p1N3FIOHMrZk1vME5wRTNC?=
 =?utf-8?Q?pRvZeBizciK/HYhWtPQS?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zkt5eC91TS90RzFkYUw4em9PbDAwQm9hQXR6YVdyYXlSVXFURFgvWFh6V2pN?=
 =?utf-8?B?R0tsYTcxQk9wQ3lLYjFuRG9TaUtTQ2VZNVRSVVpvOHV4ZllYUzk3YjU3L2pE?=
 =?utf-8?B?WERuQ1lDeXhYZmYzdnBMZkdnNG9OZFBibHk3MWJDSHYvbE96OHN3bWRTendG?=
 =?utf-8?B?ZGtHcVBWQlArdFJuelhrblhYTDB5ZjBJYU4zMUQ2TlBIM0ZWQlIrTVc4Z1l3?=
 =?utf-8?B?NjhnN0dHVDlHYUtKVnR1SzU0Njd3cXVCNmoyVTRoRHJsM2hpSjZrKzNJY0xr?=
 =?utf-8?B?cFM3UHY5TUFhcFp6TkdpR05xYWNKQ1JTYnFld0dNUS93OWJFaHNheUdKbnoy?=
 =?utf-8?B?cmEyU09tajM3VHkvRzM0bGZhcGFxdWVLNDBLL1ZFMThTVUFsbmZxdk5FNHRr?=
 =?utf-8?B?RmJJbExOUmRHWHpUUktqc3g3QzNxVGNsMWVYa1A2dHhUcVdPWDlRNlpiS0FS?=
 =?utf-8?B?SHp6SEZHVkdOT1IzdWl4czYvSkhYNjFseW9WSFlOYnZzU09Yc3hGNnJBYVlP?=
 =?utf-8?B?YkpHc2kzRjJPMHFIYWM1cDFubGYxN09TYnNUb2lFVk1hTlFyaW5rWGJvR0g0?=
 =?utf-8?B?MFZwTHVJKy9VSXd2V0JuR2VkeUswcUJmdklwdk4xMGZGckFHK2tndzRxSWtM?=
 =?utf-8?B?NnJWQVZieEduc1lZTjFqNHY3S09LNWd1MTdVRGNCL2lsRi8rUWJMMzQ1RjNl?=
 =?utf-8?B?TUxyOVNUZlQwUkNXRzVKbjZqRlV6T1V0c3lmbWpQVUthSmZrZ0h1SEd6OXZj?=
 =?utf-8?B?cVZ1TkVTTCtrUG9ya3lSME5pSnQ5N25UZ1IyKzNad1pTTll2TW51WDE5NEJK?=
 =?utf-8?B?UE1zYWVpQTcvSlFPYklhVlJCWVExeXYzd01rVTBRUnRTamRNL3BzSTdTeWhs?=
 =?utf-8?B?L084OTdGNmUvS3R3WjUxd1BCOXJTNU01Ym4wWENUVWtiK1h2SUQ3cWpDRWhq?=
 =?utf-8?B?dG9yNWt1bXltSWxMMjhCQjlwZThMSTl6LzJDdVFMZ0VPNUtGU0MwWkIvZ0lY?=
 =?utf-8?B?QUUyWVdFWnFvcGhNbUxYZXJadnBqaDl4TFRwVFlRMlBCSFh5YjRzTVV0T2tt?=
 =?utf-8?B?MXQrMWJEVndIZTI1a2RjRWVISzhXdHZyVU9BdmpjT1NYUVpPajl3cUpXL1dm?=
 =?utf-8?B?UDZwSVgzdnZuQ3hqTjB3QTRvTFFrTURtTk9qRGRTTE9lbHRlMjhudWtCWTQz?=
 =?utf-8?B?R253TnZKamFGcHc5ODhJSmRKOWxRK0hIajhKR3ZsZDlDSFdxdCtvWGl5QUov?=
 =?utf-8?B?bWhqSW1haTkxVWFWbjFnWWRYbWVsNktROFRyWm1hZTY3c2JUOG5EanBKRzZq?=
 =?utf-8?B?ZjRyNzVYdmFsVVA5YVhRbnlYUlBlbjdoQUF4Z0pTaGxITXA1MVBLekZBVlhk?=
 =?utf-8?B?MDdEdDhHeEZMUk0wWk4xL1JUMWhJaEdBTkNqSE1ZUGlRcnc2QzAwVk0vWW52?=
 =?utf-8?B?dkg5R1JQeWh5dHJrdThBZUY3dEhGaTh3dW1rSENPQ0Y0VEJteHZGa25JL0xa?=
 =?utf-8?B?L0h6ZWIzQVVmT1I2blpEWGxxeUNDcmxuM29UWkdPS2VabWZqeHNyYVcydVky?=
 =?utf-8?B?dFpUUDdSRXlOelRKSDZRV2RHOVhqeS9ocXNDZW9xOFpkNWpLUm9lVmd6SFZE?=
 =?utf-8?B?aWRERk4yWWtPT1I0YkxzVndsMUo1cUloMmUyKzNKeVQxRGxleW5IelVITDk5?=
 =?utf-8?B?aFJzZ0t3blowL1Y3aWJxZHh2RHR6ODFUVURlWmhHeFRRemdhY0VVMSt3L296?=
 =?utf-8?B?cjZhS0ZHVFo3MDRYeHEvZHpzLzRnYmk0bGpZTWIxRHhNaHowWTN6cmZ0Qk53?=
 =?utf-8?B?a1JmcW1FRkw1YllubHQxYXYwQStucUdnYWlySE5NODZwY3RVUm9yU21QNTFK?=
 =?utf-8?B?dldPSXlHOFpMTXRMTkkxcHBzbU9LbXQ1Y0pvTWV6aUJWcnV5clBVWjkwZjAx?=
 =?utf-8?Q?C5oRXO5CB591FTbFJ/AvjzQrKhbmb0/z?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 18e142c6-cb2d-45f8-123f-08df63e069c8
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 06:12:41.0529
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB15835

On suspend, freeze tears down the queues. If restore then fails, the
queues are gone but the driver does not know it. Reading the stats later
uses the freed queues (use-after-free), and unbinding the driver does
the teardown a second time (oops).

freeze sets the detached flag on the netdev, and it stays set until
restore succeeds. So use that flag: if it is set, do not touch the
queues.

Open and attach must be atomic, so do both under RTNL. Otherwise close
can run after open but before attach. It still sees a detached netdev,
so it does nothing, and NAPI stays enabled on a netdev that is down.

Found by an AI code review agent while looking at the virtio_console fix
for the same failure [1]. Reproduced in QEMU by injecting an allocation
failure with failslab; the kernel was not modified. The reproducer
passes with the fix. The kernel selftests were not run.

Answer to Sashiko. Both were there before this patch and are out of
scope here:
- Reading the queues while freeze frees them. User tasks are already
  frozen, but a kernel worker (e.g. ledtrig-netdev) can still hit it.
- XDP and AF_XDP state is not kept or cleaned up across hibernation,
  even if restore succeeds.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support =
S4")
Fixes: 8017c279196a ("net/virtio-net: Convert to hotplug state machine")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261211042721.28865-1-physicalmtea@gmail=
.com/ [1]
Tested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Signed-off-by: Jiaming Fan <fan.jiaming@hotmail.com>
---
v3:
- No code change. Rebased and retested on net at 4fce10a18a46.
- Rewrite the commit message myself, with AI assistance.
- Answer Sashiko's questions in the commit message. My reply on v2
  missed the kernel worker case.
- Add Haishuang's Tested-by, given on v2.

Test details: KASAN kernel, hibernation test cycle (pm_test=3Ddevices),
first allocation in virtnet_restore() fails. Then read the stats, link
down/up and unbind: no warnings. A second cycle brings the device back.
AF_XDP was not tested.

Haishuang's v6 handles the XDP and AF_XDP state across hibernation. It
touches the same code, so the two conflict. Either order works:
Haishuang offered to rebase if this goes in first, and posted what is
left of this patch on top of v6 in the v2 thread:
https://lore.kernel.org/all/20261227022852.12286-1-yanhaishuang@cmss.chinam=
obile.com/
https://lore.kernel.org/all/20261227041007.14042-1-yanhaishuang@cmss.chinam=
obile.com/

v2: https://lore.kernel.org/all/OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3=
PR01MB10251.jpnprd01.prod.outlook.com/
- Take RTNL around close/detach and open/attach. (Sashiko)
- Start the TX queues on restore if the netdev is down. (Sashiko)
- Read the queues only after the presence check in XDP TX and XSK
  wakeup. (Sashiko)

v1: https://lore.kernel.org/all/OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3=
PR01MB10251.jpnprd01.prod.outlook.com/

 drivers/net/virtio_net.c | 87 +++++++++++++++++++++++++++++++++++++++-----=
----
 1 file changed, 71 insertions(+), 16 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c315963..a4227c40a91a 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1506,11 +1506,24 @@ static void xsk_wakeup(struct napi_struct *napi, st=
ruct virtqueue *vq)
 	local_bh_enable();
 }
=20
+static bool virtnet_present(struct net_device *dev)
+{
+	if (!netif_device_present(dev))
+		return false;
+
+	/* For lockless readers of the queues. Pairs with
+	 * netif_device_attach() in virtnet_restore_up(): the queues are
+	 * set up before the device is marked present.
+	 */
+	smp_rmb();
+	return true;
+}
+
 static int virtnet_xsk_wakeup(struct net_device *dev, u32 qid, u32 flag)
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
=20
-	if (!netif_running(dev))
+	if (!netif_running(dev) || !virtnet_present(dev))
 		return -ENETDOWN;
=20
 	if (qid >=3D vi->curr_queue_pairs)
@@ -1632,7 +1645,7 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 {
 	struct virtnet_info *vi =3D netdev_priv(dev);
 	struct virtnet_sq_free_stats stats =3D {0};
-	struct receive_queue *rq =3D vi->rq;
+	struct receive_queue *rq;
 	struct bpf_prog *xdp_prog;
 	struct send_queue *sq;
 	int nxmit =3D 0;
@@ -1640,6 +1653,11 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 	int ret;
 	int i;
=20
+	if (!virtnet_present(dev))
+		return -ENXIO;
+
+	rq =3D vi->rq;
+
 	/* Only allow ndo_xdp_xmit if XDP is loaded on dev, as this
 	 * indicate XDP resources have been successfully allocated.
 	 */
@@ -3618,6 +3636,9 @@ static bool virtnet_send_command_reply(struct virtnet=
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
@@ -3723,7 +3744,7 @@ static void virtnet_stats(struct net_device *dev,
 	unsigned int start;
 	int i;
=20
-	for (i =3D 0; i < vi->max_queue_pairs; i++) {
+	for (i =3D 0; vi->rq && i < vi->max_queue_pairs; i++) {
 		u64 tpackets, tbytes, terrors, rpackets, rbytes, rdrops;
 		struct receive_queue *rq =3D &vi->rq[i];
 		struct send_queue *sq =3D &vi->sq[i];
@@ -3857,6 +3878,9 @@ static int virtnet_close(struct net_device *dev)
 	struct virtnet_info *vi =3D netdev_priv(dev);
 	int i;
=20
+	if (!netif_device_present(dev))
+		return 0;
+
 	/* Prevent the config change callback from changing carrier
 	 * after close
 	 */
@@ -5702,26 +5726,30 @@ static void virtnet_get_queue_stats_rx(struct net_d=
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
@@ -5802,15 +5830,14 @@ static void virtnet_freeze_down(struct virtio_devic=
e *vdev)
 	flush_work(&vi->config_work);
 	disable_rx_mode_work(vi);
=20
-	if (netif_running(vi->dev)) {
-		rtnl_lock();
+	rtnl_lock();
+	if (netif_running(vi->dev))
 		virtnet_close(vi->dev);
-		rtnl_unlock();
-	}
=20
 	netif_tx_lock_bh(vi->dev);
 	netif_device_detach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+	rtnl_unlock();
 }
=20
 static int init_vqs(struct virtnet_info *vi);
@@ -5830,17 +5857,24 @@ static int virtnet_restore_up(struct virtio_device =
*vdev)
=20
 	virtio_device_ready(vdev);
=20
+	rtnl_lock();
 	if (netif_running(vi->dev)) {
-		rtnl_lock();
 		err =3D virtnet_open(vi->dev);
-		rtnl_unlock();
-		if (err)
+		if (err) {
+			rtnl_unlock();
 			goto err_destroy_pools;
+		}
+	} else {
+		/* The device may have been closed while detached, leaving the
+		 * queues stopped by detach. Attach only wakes a running device.
+		 */
+		netif_tx_start_all_queues(vi->dev);
 	}
=20
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+	rtnl_unlock();
=20
 	enable_rx_mode_work(vi);
 	return 0;
@@ -6220,10 +6254,16 @@ static int virtnet_xdp_set(struct net_device *dev, =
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
@@ -6416,6 +6456,9 @@ static void virtnet_free_queues(struct virtnet_info *=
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
@@ -6636,8 +6679,10 @@ static int virtnet_alloc_queues(struct virtnet_info =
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
@@ -6678,6 +6723,8 @@ static ssize_t mergeable_rx_buffer_size_show(struct n=
etdev_rx_queue *queue,
 	struct ewma_pkt_len *avg;
=20
 	BUG_ON(queue_index >=3D vi->max_queue_pairs);
+	if (!vi->rq)
+		return -ENODEV;
 	avg =3D &vi->rq[queue_index].mrg_avg_pkt_len;
 	return sprintf(buf, "%u\n",
 		       get_mergeable_buf_len(&vi->rq[queue_index], avg,
@@ -7265,8 +7312,10 @@ static void remove_vq_common(struct virtnet_info *vi=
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
@@ -7278,7 +7327,10 @@ static void virtnet_remove(struct virtio_device *vde=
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
@@ -7287,6 +7339,9 @@ static __maybe_unused int virtnet_freeze(struct virti=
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

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3

