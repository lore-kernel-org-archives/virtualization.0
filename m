Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334523;
	b=Krua+0XDYnhmsGcXoe6YoXQNJ/JQzjv+sLl+PFSVAbpdyUl5jObEzTSZi5vHappIWVQ3
	 ZjXhsFgmolTflRhj9VOjvPrEpFOb0Ic/XBoPtM4naD/x7cPByTmjj2w591cy9bqjCSS4d
	 pS+JrEXA0E+YgOihgFDieffAfyZoerjzQZeG2rWPgE/umi8jdqdw/OkojqXRIRCW6KPP+
	 K0xtH3bdOe8nmtzS1X4eHN9g98E+zzoEmriV8lOsUpwcNN3lDoTgc0p7VYcIRXv3TIOII
	 6FdtHvnXRX0IHdC8LiSb+kODycyxvyEPbYwpnB1vpW2pTvoq3d2WE/CTXoExCEs4xLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334523;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=WpaUMwpSKJkbT6K8qNK5CHbJHRvseIf1bl1ED9q9ZZQ=;
	b=xi/5R+G6+QBCtTMgb2szySpvlDsPPSKomHUy1nlpJcFlyd7FNmw+HxBVyIpNg2gMhBGT
	 pywhuTj9sDQ/dxCBz3CpXOAuu6nsXXkIT8pc4ZBC8JbFnFRPRC8XH/4CfbB75b9c7W/8n
	 V3va/gKD/w2EiFGe5rfnLQlww/j8gH66dKOgGepqahJ3RhJj8I4qxfeeF2KWaJGW9g8Fr
	 +cES+wj5nCXxOZ5Yv0Ch5oAaP3EYK1DckxL1CSmNvj/ia9APqQJlZlXjppIFOq0HJfPRH
	 Sj5Idqw3vTgMrP/9gw3w1ReKDBHr9xqWcCDLlcz5aym19Svu3Q9UplMbO8XRJ4nXCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A40CE606A31D;
	Tue, 15 Dec 2026 11:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8CxvtDxJSFr8LYoAA--.5979S3;
	Tue, 15 Dec 2026 19:35:13 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxtMzuJSFrEDw9AA--.27482S2;
	Tue, 15 Dec 2026 19:35:10 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Fix off-by-one in pv_enable_steal_time()
To: Zeng Chi <zeng_chi911@163.com>, jgross@suse.com, ajay.kaher@broadcom.com,
 alexey.makhalov@broadcom.com, chenhuacai@kernel.org, kernel@xen0n.name
Cc: virtualization@lists.linux.dev, x86@kernel.org,
 loongarch@lists.linux.dev, zengchi@kylinos.cn
References: <20261215082615.3477299-1-zeng_chi911@163.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <f45cceac-0072-5228-90bf-089c566f5170@loongson.cn>
Date: Tue, 15 Dec 2026 19:36:15 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215082615.3477299-1-zeng_chi911@163.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxtMzuJSFrEDw9AA--.27482S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7KFW8KrWxXrWUCr4rJrW5urX_yoW8XFWrpF
	WjkF1rtrW8G3W7Ja9Fgr4kurW3J39rCa12gF9FkFyYkrs7XF1jgFy8CFW5XF90vw1kCF4F
	9F9a93srt3WqqacCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUBFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	XVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxk0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jepB-UUUUU=



On 2026/12/15 下午4:26, Zeng Chi wrote:
> From: Zeng Chi <zengchi@kylinos.cn>
> 
> pv_enable_steal_time() checks that struct kvm_steal_time is in one page
> by comparing PFN_DOWN(addr) with PFN_DOWN(addr + sizeof(*st)). However
> addr + sizeof(*st) is the first byte after the structure, so the check
> fails when the structure is located at the end of a page. In that case
> "Illegal PV steal time addr" is printed and steal time is not enabled.
> 
> The structure is 64 bytes and aligned to 64 bytes, it never crosses a
> page boundary, so this is the only case where the check can fail.
> 
> Use addr + sizeof(*st) - 1 to get the last byte of the structure.
> 
> Fixes: 03779999ac30 ("LoongArch: KVM: Add PV steal time support in guest side")
> Signed-off-by: Zeng Chi <zengchi@kylinos.cn>
> ---
>   arch/loongarch/kernel/paravirt.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/loongarch/kernel/paravirt.c b/arch/loongarch/kernel/paravirt.c
> index e8965a3f8082..91a8ecfd8ba9 100644
> --- a/arch/loongarch/kernel/paravirt.c
> +++ b/arch/loongarch/kernel/paravirt.c
> @@ -221,7 +221,7 @@ static int pv_enable_steal_time(void)
>   	addr = per_cpu_ptr_to_phys(st);
>   
>   	/* The whole structure kvm_steal_time should be in one page */
> -	if (PFN_DOWN(addr) != PFN_DOWN(addr + sizeof(*st))) {
> +	if (PFN_DOWN(addr) != PFN_DOWN(addr + sizeof(*st) - 1)) {
>   		pr_warn("Illegal PV steal time addr %lx\n", addr);
>   		return -EFAULT;
>   	}
> 
Reviewed-by: Bibo Mao <maobibo@loongson.cn>

